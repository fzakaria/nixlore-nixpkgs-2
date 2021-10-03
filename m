From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sun, 03 Oct 2021 00:01:16 +0000
Message-ID: <140309.rc720744648@nixpkgs.nixlore.dev>
In-Reply-To: <140309.patch.3d45f134ee89@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.patch.3d45f134ee89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720744648
X-GitHub-Login: SuperSandro2000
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

Please be more specific which files need patching.
