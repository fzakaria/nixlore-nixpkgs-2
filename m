From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop 5.0.4: error finding yubikey
Date: Thu, 26 Nov 2020 10:05:56 +0000
Message-ID: <104940.c734202742@nixpkgs.nixlore.dev>
In-Reply-To: <104940@nixpkgs.nixlore.dev>
References: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940#issuecomment-734202742
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ which yubioath-desktop
/home/martin/.nix-profile/bin/yubioath-desktop
$ stat -c %N /home/martin/.nix-profile/bin/yubioath-desktop
'/home/martin/.nix-profile/bin/yubioath-desktop' -> '/nix/store/glwqgxsx6cm7wsraia82b8n70vfqnjrn-yubioath-desktop-5.0.4/bin/yubioath-desktop'
```

@Mic92 When running a pure shell, it works! And there are no error messages anymore. Guess there is something wrong in my nix setup. For completeness, here is the output of the successful run:

```bash
[nix-shell:~]$ yubioath-desktop
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/run/user/1000/runtime-martin'
Got library name:  "/nix/store/rfa6i5camxmw8xyxm7kwdsgkvkq875vy-pyotherside-1.5.9/lib/qt-5.15.0/qml/io/thp/pyotherside/libpyothersideplugin.so"
...
```
