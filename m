From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 03:37:30 +0000
Message-ID: <142789.rc735236302@nixpkgs.nixlore.dev>
In-Reply-To: <142789.r787627202@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev> <142789.r787627202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#discussion_r735236302
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [ dulwich ];
> +
> +  # Needs patch to work with Mercurial 4.8
> +  # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg
> +  patches =
> +    fetchpatch {
> +      url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";

Gives me a 404. Repo seems to be located at https://foss.heptapod.net/mercurial/hg-git now.
