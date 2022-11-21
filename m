From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.filemagic: remove
Date: Mon, 21 Nov 2022 01:26:32 +0000
Message-ID: <201900.rc1027396523@nixpkgs.nixlore.dev>
In-Reply-To: <201900.patch.a2972fca8cd5@nixpkgs.nixlore.dev>
References: <201900@nixpkgs.nixlore.dev> <201900.patch.a2972fca8cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201900#discussion_r1027396523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
> @@ -4816,9 +4816,6 @@
>      "setuptools",
>      "setuptools-scm"
>    ],
> -  "filemagic": [
> -    "setuptools"
> -  ],

poetry2nix is managed outside of nixpkgs (yes, I know) and we shouldn't touch and to an extend don't care to much about it.
