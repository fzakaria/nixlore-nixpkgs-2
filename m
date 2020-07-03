From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.9.4 -> 1.9.6
Date: Fri, 03 Jul 2020 01:35:21 +0000
Message-ID: <92001.rc449334986@nixpkgs.nixlore.dev>
In-Reply-To: <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
References: <92001@nixpkgs.nixlore.dev> <92001.patch.9c81792dbe31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92001#discussion_r449334986
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -1,12 +1,17 @@
> -{ stdenv, python3Packages, nix, ronn }:
> +{ stdenv
> +, python

not needed, not to mention it would bring in python2
```suggestion
```
