From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Wed, 22 Jul 2020 01:02:14 +0000
Message-ID: <93296.rc458473485@nixpkgs.nixlore.dev>
In-Reply-To: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r458473485
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -0,0 +1,26 @@
> +{ fetchFromGitHub, stdenv, pcre2, boost, zlib, lzham }:
> +
> +let
> +  pname = "ugrep";
> +  version = "2.4.1";
> +in stdenv.mkDerivation {
> +  pname = pname;
> +  version = version;

```suggestion
stdenv.mkDerivation rec {
  pname = "ugrep";
  version = "2.4.1";
```
you can do this. it's shorter and easier to read i think
