From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puddletag: 2.0.1 -> 2.1.1
Date: Wed, 09 Mar 2022 01:44:16 +0000
Message-ID: <163331.rc822219787@nixpkgs.nixlore.dev>
In-Reply-To: <163331.patch.5fdbd4f30ab4@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev> <163331.patch.5fdbd4f30ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331#discussion_r822219787
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromaprint/default.nix b/pkgs/development/python-modules/chromaprint/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, python3

python modules are not given a specific python version as they can be built against multiple versions. Instead guard on versions.
