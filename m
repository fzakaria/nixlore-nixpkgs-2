From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-fonts: add font selection parameter
Date: Thu, 17 Nov 2022 23:31:27 +0000
Message-ID: <201556.rc1025838530@nixpkgs.nixlore.dev>
In-Reply-To: <201556.patch.2d2477fc2ef4@nixpkgs.nixlore.dev>
References: <201556@nixpkgs.nixlore.dev> <201556.patch.2d2477fc2ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201556#discussion_r1025838530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -1,27 +1,35 @@
> [...]
> -    rev = "2fba0d68602b7eb3374d030c1c34939de56023f9";
> -    sha256 = "sha256-IFkKwRRyZeOXD8/9n8UDrruUKK6oQK4BD9wYN2dmSAc=";
> +    rev = "83e116a566eda04a2469a11ee562cef1d7b33e4f";
> +    sha256 = "sha256-sSabk+VWkoXj1Nzv9ufgIU/nkfKf4XkZU1SO+j+eSPA=";
>    };
>  
> -  patchPhase = ''
> +   postPatch = ''

```suggestion
  postPatch = ''
```
