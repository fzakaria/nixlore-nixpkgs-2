From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Sun, 28 May 2023 15:27:27 +0000
Message-ID: <234582.rc1208578486@nixpkgs.nixlore.dev>
In-Reply-To: <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1208578486
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pygtrie
> +, aenum
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-ndn";
> +  version = "0.3-1";

There are no git tags, but according to PyPI, it looks like the latest release, 0.3-3, is [this commit](https://github.com/named-data/python-ndn/commit/8a852659139e974d7a624b40a9145b4844c9af07).
