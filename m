From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 21 Oct 2021 09:34:37 +0000
Message-ID: <139075.rc733497605@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r733497605
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -262,11 +262,11 @@ in {
>        } // (magics.${system} or (throw "Cannot create binfmt registration for system ${system}"));
>      }) cfg.emulatedSystems);
>      # TODO: add a nix.extraPlatforms option to NixOS!

This TODO can go.
