From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Thu, 16 Feb 2023 20:51:42 +0000
Message-ID: <215176.rc1109010844@nixpkgs.nixlore.dev>
In-Reply-To: <215176.rc1108975181@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev> <215176.rc1108975181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#discussion_r1109010844
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pymorphy3-dicts-uk
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pymorphy3";
> +  version = "1.2.0";
> +
> +  disabled = !isPy3k;

Good catch. Looks like all versions of python3 are supported, so I removed `disabled` altogether.
