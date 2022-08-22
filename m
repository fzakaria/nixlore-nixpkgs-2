From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Mon, 22 Aug 2022 12:30:20 +0000
Message-ID: <168268.rc951379881@nixpkgs.nixlore.dev>
In-Reply-To: <168268.rc951330733@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.rc951330733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r951379881
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "quart";
> +  version = "0.17.0";
> +  disabled = pythonOlder "3.7";
> +  format = "pyproject";
> +
> +  src = fetchFromGitLab {
> +    owner = "pgjones";

Changed source to `github.com/pallets/quart`.
Bumped up version to `0.18.0`.
Changed PR target to `staging`

Thanks :-)
