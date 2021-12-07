From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Tue, 07 Dec 2021 04:32:24 +0000
Message-ID: <149241.rc763620299@nixpkgs.nixlore.dev>
In-Reply-To: <149241.patch.e3b0210556a8@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev> <149241.patch.e3b0210556a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#discussion_r763620299
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
> @@ -75,3 +75,10 @@ as [Trezor](https://trezor.io/).
>  ```nix
>  boot.initrd.luks.devices."/dev/sda2".fido2.passwordLess = true;
>  ```
> +
> +With a passwordless setup described above, you can enable `askForPin` if your

remember to run `./nixos/doc/manual/md-to-db.sh` after making changes to the manual
