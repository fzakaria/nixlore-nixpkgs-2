From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnm: init at 4.0.9
Date: Mon, 13 Feb 2023 02:15:36 +0000
Message-ID: <215131.rc1103935624@nixpkgs.nixlore.dev>
In-Reply-To: <215131.patch.44fb70457ac1@nixpkgs.nixlore.dev>
References: <215131@nixpkgs.nixlore.dev> <215131.patch.44fb70457ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215131#discussion_r1103935624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jpcre2/default.nix b/pkgs/development/libraries/jpcre2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchFromGitHub
> +, pcre2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "jpcre2";
> +  version = "10.32.01";
> +  rev = version;

Why is rev here set? Seems unused to me.
