From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: init at unstable-2021-01-13
Date: Thu, 14 Jan 2021 06:45:49 +0000
Message-ID: <109305.rc557074435@nixpkgs.nixlore.dev>
In-Reply-To: <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
References: <109305@nixpkgs.nixlore.dev> <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109305#discussion_r557074435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "rizinorg";
> +    repo = "rizin";
> +    rev = "ca2471ae9596176c656f065ed74c480f13784e1b";
> +    sha256 = "0qigy1px0jy74c5ig73dc2fqjcy6vcy76i25dx9r3as6zfpkkaxj";
> +  };
> +
> +  postPatch = let
> +    capstone = fetchFromGitHub {

Please move this to a let in before mkDerivation.
