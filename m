From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Tue, 01 Sep 2020 13:41:36 +0000
Message-ID: <96873.rc481146347@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc480470651@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc480470651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r481146347
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pabot/default.nix b/pkgs/development/python-modules/pabot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "pabot";
> +  version = "1.8.0";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "robotframework-pabot";
> +    sha256 = "dbae4340159875026540f6456922a5893431701cbbc2d165b6b24661e2ca665c";
> +    extension = "tar.gz";

Sorry, this file should not even have gotten into tho PR. I'll remove it.
