From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sun, 03 Oct 2021 10:43:55 +0000
Message-ID: <140309.rc720808193@nixpkgs.nixlore.dev>
In-Reply-To: <140309.rc720744648@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.rc720744648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720808193
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gkraken/default.nix b/pkgs/tools/system/gkraken/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    rev = version;
> +    sha256 = "085zz6m7c3xzsrvkw50gbbz8l9fmswxj2hjya2f52dvgs8daijdy";
> +  };
> +
> +  format = "other";
> +
> +  postPatch = ''
> +    patchShebangs .

Done.
