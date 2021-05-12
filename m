From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 15:11:58 +0000
Message-ID: <122670.rc631133125@nixpkgs.nixlore.dev>
In-Reply-To: <122670.rc630972806@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.rc630972806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r631133125
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynetbox/default.nix b/pkgs/development/python-modules/pynetbox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "6.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "netbox-community";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0di07rny3gqdfb0rf7hm3x03rpn7rydpv3lrl7cak2ccpqm0wzhl";
> +    leaveDotGit = true;

Neat! Thanks for the tip.
