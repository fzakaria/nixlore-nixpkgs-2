From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rep: init at 0.2.1
Date: Wed, 14 Oct 2020 12:48:03 +0000
Message-ID: <100448.rc504647944@nixpkgs.nixlore.dev>
In-Reply-To: <100448.rc504465561@nixpkgs.nixlore.dev>
References: <100448@nixpkgs.nixlore.dev> <100448.rc504465561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100448#discussion_r504647944
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rep/default.nix b/pkgs/development/tools/rep/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rep";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eraserhd";
> +    repo = "rep";
> +    rev = "f71dfc3c99448827dd209f66ac20456a5d988506";

This was because of a nix-specific Makefile tweak committed after release, but I made a point release to clear it up.
