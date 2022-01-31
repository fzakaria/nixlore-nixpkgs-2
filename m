From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 05:04:22 +0000
Message-ID: <152069.rc795344942@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.70359744ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795344942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/default.nix b/pkgs/development/python-modules/seafobj/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "seafobj";
> +  version = "unstable-2021-07-08";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafobj";
> +    rev = "df13a98e7e32c926083ca60bb7fb1bbc4dfcdbd0"; # using a fixed revision because upstream may re-tag releases :/

This comment doesn't make sense, you didn't package a specific version.
