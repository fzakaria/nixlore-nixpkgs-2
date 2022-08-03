From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biliass: 1.3.5 -> 1.3.4
Date: Wed, 03 Aug 2022 14:18:23 +0000
Message-ID: <184012.rc936724560@nixpkgs.nixlore.dev>
In-Reply-To: <184012.rc933999486@nixpkgs.nixlore.dev>
References: <184012@nixpkgs.nixlore.dev> <184012.rc933999486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184012#discussion_r936724560
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -2,20 +2,20 @@
>  , buildPythonPackage
>  , fetchPypi
>  , pythonOlder
> -, protobuf
> +, protobuf4_21

> We cannot handle multiple versions of a package in the same package set.

Is this a bug? What's a package set?

> Thus, if you really want it available as an importable library, it simply needs to reuse the protobuf used there.

What's an importable library?

> If that's not possible, then we just need to stick with the older version.

Do you mean patch the source code to downgrade the lib? By the way, any idea why it suddenly failed to build?
