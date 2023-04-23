From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] hexdiff: init at unstable-2018-01-24
Date: Sun, 23 Apr 2023 02:19:42 +0000
Message-ID: <227680.rc1174494065@nixpkgs.nixlore.dev>
In-Reply-To: <227680.r1396822131@nixpkgs.nixlore.dev>
References: <227680@nixpkgs.nixlore.dev> <227680.r1396822131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227680#discussion_r1174494065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexdiff/default.nix b/pkgs/tools/misc/hexdiff/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hexdiff";
> +  version = "unstable-2018-01-24";
> +  src = fetchFromGitHub {
> +    owner = "ahroach";
> +    repo = "${pname}";

Don't parameterize `pname`.

```suggestion
    repo = "hexdiff";
```
