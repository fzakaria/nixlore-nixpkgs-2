From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicale: 3.0.5 -> 3.0.6
Date: Sat, 16 Jan 2021 10:11:10 +0000
Message-ID: <109504.rc558835508@nixpkgs.nixlore.dev>
In-Reply-To: <109504.patch.470fc224b7d2@nixpkgs.nixlore.dev>
References: <109504@nixpkgs.nixlore.dev> <109504.patch.470fc224b7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109504#discussion_r558835508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radicale/3.x.nix b/pkgs/servers/radicale/3.x.nix
> @@ -1,15 +1,12 @@
> [...]
>  
> -  # No tests in PyPI tarball
> -  src = fetchFromGitHub {
> -    owner = "Kozea";
> -    repo = "Radicale";
> -    rev = version;
> -    sha256 = "0w8qkjm7b62cr49dbis41kvv3179sfmvvzlhlc0rbqss6vmwbq4p";
> +  src = python3.pkgs.fetchPypi {

Do they ship the tests on pypi again?
