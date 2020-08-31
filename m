From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Mon, 31 Aug 2020 23:26:02 +0000
Message-ID: <96873.rc480470651@nixpkgs.nixlore.dev>
In-Reply-To: <96873@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r480470651
X-GitHub-Login: jonringer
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

default
```suggestion
```
