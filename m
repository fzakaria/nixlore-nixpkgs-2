From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: Update Cargo hash
Date: Fri, 30 Apr 2021 16:59:33 +0000
Message-ID: <121278.c830230665@nixpkgs.nixlore.dev>
In-Reply-To: <121278@nixpkgs.nixlore.dev>
References: <121278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121278#issuecomment-830230665
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121278` at 487ea433 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  374 packages marked as broken and skipped:

- aldor
- atom-beta
- cassandra_2_1
- cassandra_2_2
- dockbarx
- electron_3
- electron_4
- electron_5
- foo-yc20
- gimpPlugins.exposureBlend
- ...

  1795 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- R
- Sylk
- _1password-gui
- abcl
- accountsservice
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ...

  13 packages built successfully:

- cinnamon.cjs
- gjs (gnome3.gjs)
- gnome2.GConf
- gnome2.gnome_vfs
- gnupg (gnupg22)
- gpgme
- jre8
- jsawk
- pcsclite
- plowshare
- polkit
- rust-cbindgen
- spidermonkey_78

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/cbindgen/default.nix:22:3:
```
   |
22 |   checkFlags = [
   |   ^
```
