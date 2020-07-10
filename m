From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loop: 2018-12-04 -> 2020-07-08
Date: Fri, 10 Jul 2020 11:17:10 +0000
Message-ID: <92817.rc452781999@nixpkgs.nixlore.dev>
In-Reply-To: <92817.patch.4a2327e7f198@nixpkgs.nixlore.dev>
References: <92817@nixpkgs.nixlore.dev> <92817.patch.4a2327e7f198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92817#discussion_r452781999
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loop/default.nix b/pkgs/tools/misc/loop/default.nix
> @@ -1,16 +1,16 @@
>  { stdenv, fetchFromGitHub, rustPlatform }:
>  
>  rustPlatform.buildRustPackage {
> -  name = "loop-unstable-2018-12-04";
> +  name = "loop-unstable-2020-07-08";

Since this is being updated, it's also a good opportunity to modernize this:

```suggestion
  pname = "loop";
  version = "unstable-2020-07-08";
```
