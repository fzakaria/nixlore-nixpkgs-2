From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Thu, 07 Apr 2022 15:04:12 +0000
Message-ID: <147036.rc845246127@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc845145133@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc845145133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r845246127
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "uri-template";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "plinss";
> +    repo = "uri_template";
> +    rev = "v1.2.0";

Done, all others use the version already. (btw this is my mess-up while trying to adjust the source of this package, not @kvark's)
