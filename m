From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: init at unstable-2022-08-05
Date: Fri, 05 Aug 2022 21:33:47 +0000
Message-ID: <185308.rc939252470@nixpkgs.nixlore.dev>
In-Reply-To: <185308.patch.445725069637@nixpkgs.nixlore.dev>
References: <185308@nixpkgs.nixlore.dev> <185308.patch.445725069637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185308#discussion_r939252470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/silice/default.nix b/pkgs/development/compilers/silice/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  version = "unstable-2022-08-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "sylefeb";
> +    repo = pname;
> +    rev = "e26662ac757151e5dd8c60c45291b44906b1299f";
> +    sha256 = "sha256-Q1JdgDlEErutZh0OfxYy5C4aVijFKlf6Hm5Iv+1jsj4=";
> +    fetchSubmodules = true;

The first two submodules look pretty specific to this software but we should remove pybind11 and use ours.

https://github.com/sylefeb/Silice/blob/master/.gitmodules
