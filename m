From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamilalisp: init at 0.2
Date: Sun, 11 Jun 2023 23:41:46 +0000
Message-ID: <236816.rc1225958796@nixpkgs.nixlore.dev>
In-Reply-To: <236816.patch.71aa630ef6ed@nixpkgs.nixlore.dev>
References: <236816@nixpkgs.nixlore.dev> <236816.patch.71aa630ef6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236816#discussion_r1225958796
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/kamilalisp/default.nix b/pkgs/development/interpreters/kamilalisp/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, jre, lib, makeWrapper }:

One per line, for better diffs

```suggestion
{ lib
, stdenv
, fetchurl
, jre
, makeWrapper
}:
```
