From: "indocomsoft" <indocomsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu 5.2.0: rm: cannot remove '.../share/applications/qemu.desktop': No such file or directory
Date: Tue, 26 Jan 2021 02:01:31 +0000
Message-ID: <110772.c767232543@nixpkgs.nixlore.dev>
In-Reply-To: <110772@nixpkgs.nixlore.dev>
References: <110772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110772#issuecomment-767232543
X-GitHub-Login: indocomsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually pulled in as part of my nixos configuration:
```
  boot.binfmt.emulatedSystems = [
    "aarch64-linux"
    "armv7l-linux"
  ];
```

I suspect this is the reason that the desktop files are not created, and thus cannot be removed?
