From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbc: 1.4 -> 1.5
Date: Mon, 18 Jan 2021 11:25:27 +0000
Message-ID: <106450.rc559498006@nixpkgs.nixlore.dev>
In-Reply-To: <106450.patch.841fc9944ec2@nixpkgs.nixlore.dev>
References: <106450@nixpkgs.nixlore.dev> <106450.patch.841fc9944ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106450#discussion_r559498006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sbc/default.nix b/pkgs/development/libraries/sbc/default.nix
> @@ -1,11 +1,12 @@
>  { stdenv, fetchurl, pkgconfig, libsndfile }:

```suggestion
{ stdenv, fetchurl, pkg-config, libsndfile }:
```
