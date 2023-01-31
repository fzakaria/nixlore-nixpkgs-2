From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mpy-utils`: Init at 0.1.13
Date: Tue, 31 Jan 2023 08:29:55 +0000
Message-ID: <213165.rc1091593621@nixpkgs.nixlore.dev>
In-Reply-To: <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
References: <213165@nixpkgs.nixlore.dev> <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213165#discussion_r1091593621
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mpy-utils/default.nix b/pkgs/tools/misc/mpy-utils/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildPythonApplication rec {
> +  pname = "mpy-utils";
> +  version = "0.1.13";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-die8hseaidhs9X7mfFvV8C8zn0uyw08gcHNqmjl+2Z4=";

You're using a SRI hash, so you should assign it to `hash` instead of `sha256`
