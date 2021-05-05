From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity-gtk3: re-introduce at 3.0.2
Date: Wed, 05 May 2021 11:23:43 +0000
Message-ID: <121788.rc626481054@nixpkgs.nixlore.dev>
In-Reply-To: <121788.patch.5545fe72eaaf@nixpkgs.nixlore.dev>
References: <121788@nixpkgs.nixlore.dev> <121788.patch.5545fe72eaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121788#discussion_r626481054
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -29,24 +29,26 @@
> [...]
> +, epoxy
> +, libXdmcp
> +, libXtst
> +, libpthreadstubs
> +, libselinux
> +, libsepol
> +, libxkbcommon
> +, utillinux

> `anonymous function at <…>/pkgs/applications/audio/audacity/default.nix:1:1 called without required argument 'utillinux'`

https://github.com/NixOS/nixpkgs/blob/ce93c98ce2243a8228419fcfbe97fd87f3c5f99e/pkgs/top-level/aliases.nix#L817
```suggestion
, util-linux
```
same in `buildInputs`.
