From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Sat, 30 Jul 2022 00:16:06 +0000
Message-ID: <183005.rc933694319@nixpkgs.nixlore.dev>
In-Reply-To: <183005.rc932889704@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev> <183005.rc932889704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#discussion_r933694319
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/ciftilib/default.nix b/pkgs/development/libraries/science/biology/ciftilib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "ciftilib";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Washington-University";
> +    repo = "CiftiLib";
> +    rev = "v${version}";
> +    sha256 = "xc2dpMse4SozYEV/w3rXCrh1LKpTThq5nHB2y5uAD0A=";

Changed.
