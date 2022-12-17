From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Sat, 17 Dec 2022 09:27:45 +0000
Message-ID: <205364.rc1051375170@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1051189523@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1051189523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1051375170
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -4,64 +4,81 @@
> [...]
>  in
>  
> -assert assertIllegal;
> +assert assertAccent;
>  assert assertSize;
> -assert assertUnknown;
> +assert assertTweaks;
> +assert assertVariants;

That's how it's been done since the existence of asserts in this package. If there's a better way, can you point me to it so I can update this?
