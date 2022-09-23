From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 13:04:10 +0000
Message-ID: <191532.rc978626417@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978583177@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978583177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978626417
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleach-allowlist/default.nix b/pkgs/development/python-modules/bleach-allowlist/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "yourcelf";
> +    repo = "bleach-allowlist";
> +    # FIXME: see https://github.com/yourcelf/bleach-allowlist/issues/5
> +    rev = "05484ab6a6da1ccedee25709595f11f0981b3192";
> +    sha256 = "sha256-/EEw6QaCLThYZCpjtbhPF7D56DbRymkAU2DqJ2J/F8M=";
> +  };

:+1:
