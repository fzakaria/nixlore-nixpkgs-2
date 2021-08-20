From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 10:46:25 +0000
Message-ID: <133539.rc692851959@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc692845236@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc692845236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692851959
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gudhi";
> +  version = "3.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "GUDHI";
> +    repo = "gudhi-devel";
> +    rev = "tags/gudhi-release-${version}";

That's the actual tag name in that project: not `gudhi-release-3.4.1` but `tags/gudhi-release-3.4.1`.
