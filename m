From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:45:28 +0000
Message-ID: <207039.rc1171948949@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171876892@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171876892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171948949
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -108,9 +108,9 @@ in
>        machine.start()
>        machine.wait_for_unit("multi-user.target")
>  
> -      machine.succeed("test -e /run/current-system/bootspec/boot.json")

I could do a PR for the sake of doing a PR but they're already in a separate atomic commit: https://github.com/NixOS/nixpkgs/pull/207039/commits/837efc6b31c62c4341df859f532a4df6188aa75f so I think it's harmless? I can do another PR if you want.
