From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Sun, 14 Jan 2024 05:13:02 +0000
Message-ID: <226867.c1890850320@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1890850320
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm there is seems no this issue on unstable, but I've found another one - Can't start virtual device: qemu libpixmin not found.
`"/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory"`

Here is log:

```
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] ==== STARTING PLAYER (pre-start) ====
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] Player version: "3.5.1" 20231004-7ab9f7e60c
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] args: ("/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/player", "--vm-name", "45e09fa4-f57c-4b12-a6c3-6f9f864ccced", "--resume")
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] Theme assetsUrl "qrc:/themes/default"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Loading "qemu" plugin
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Constructing engine
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Chipset: "AuthenticAMD"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] CPUID 0x80000001 (AMD): ECX= "7ed8320b"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] QEMU path: "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Initializing engine
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Call: ("--version")
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] Return code: 127
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] Output command: "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [warning] [VMTools] 127 "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory\n" ""
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64" --version failed.
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] VMX/SVM CPU availability: false
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] VM engine version: ""
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] See no QEMU process with PID 149202
2024-01-14T08:04:26+03:00 [Genymotion:149928] [debug] Received remote message QMap(("endpoint", QVariant(QString, "setDeviceStatus"))("status", QVariant(QString, "BOOTING"))("uuid", QVariant(QString, "45e09fa4-f57c-4b12-a6c3-6f9f864ccced")))
2024-01-14T08:04:26+03:00 [Genymotion:149928] [info] setDeviceStatus "45e09fa4-f57c-4b12-a6c3-6f9f864ccced" DeviceListModel::Status::BOOTING
2024-01-14T08:04:34+03:00 [Genymotion:149928] [debug] Received remote message QMap(("endpoint", QVariant(QString, "setDeviceStatus"))("status", QVariant(QString, "OFF"))("uuid", QVariant(QString, "45e09fa4-f57c-4b12-a6c3-6f9f864ccced")))
2024-01-14T08:04:34+03:00 [Genymotion:149928] [info] setDeviceStatus "45e09fa4-f57c-4b12-a6c3-6f9f864ccced" DeviceListModel::Status::OFF

```

Should I create another issue?
