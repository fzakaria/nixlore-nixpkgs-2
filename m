From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: init at 202202
Date: Tue, 02 Aug 2022 09:03:56 +0000
Message-ID: <176312.rc935302913@nixpkgs.nixlore.dev>
In-Reply-To: <176312.rc933910459@nixpkgs.nixlore.dev>
References: <176312@nixpkgs.nixlore.dev> <176312.rc933910459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176312#discussion_r935302913
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -11,6 +11,22 @@
>  }:
>  
>  let
> +# TODO: this needs to live somewhere else, provided by roberth

Maybe in `lib/customisation.nix`?
I'm sorry that I didn't find this earlier.
