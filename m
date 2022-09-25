From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deheader: init at 1.8
Date: Sun, 25 Sep 2022 00:17:50 +0000
Message-ID: <188442.rc979333852@nixpkgs.nixlore.dev>
In-Reply-To: <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
References: <188442@nixpkgs.nixlore.dev> <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188442#discussion_r979333852
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/deheader/default.nix b/pkgs/development/tools/misc/deheader/default.nix
> @@ -0,0 +1,64 @@
> +{ lib, stdenv, python3, xmlto, docbook-xsl-nons, fetchFromGitLab }:

```suggestion
{ lib
, stdenv
, python3
, xmlto
, docbook-xsl-nons
, fetchFromGitLab
}:
```

For cleaner diffs in case inputs change.
