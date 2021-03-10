From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Wed, 10 Mar 2021 04:51:04 +0000
Message-ID: <115270.rc591035899@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc590723647@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc590723647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r591035899
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +mkDerivation rec {
> +  pname = "kitsas";
> +  version = "2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "artoh";
> +    repo = "kitupiikki";
> +    rev = "v" + version;

and also changed this
