From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 14:00:36 +0000
Message-ID: <170618.rc859838563@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.1c2c2009fc66@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.1c2c2009fc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859838563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -13,19 +13,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner  = pname;
>      repo   = pname;
>      rev    = version;
> -    sha256 = "1y9f071bdl66rsx42j16j5v53h85xra5qlg860rz3m054s2rmin9";
> +    sha256 = "jTVGqNgro2QPD5x/RiR6hyYNXnJDqLnFH6RPNv0IjuE=";
> +    leaveDotGit=true;

What for? `leaveDotGit` has reproducibility problems, so I'd prefer to patch out any magic version number resolution instead (we have the information available anyways.
