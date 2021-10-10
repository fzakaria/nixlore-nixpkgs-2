From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: libbde at 20210605
Date: Sun, 10 Oct 2021 18:08:56 +0000
Message-ID: <140684.rc725676321@nixpkgs.nixlore.dev>
In-Reply-To: <140684.patch.5d9bd0452fa6@nixpkgs.nixlore.dev>
References: <140684@nixpkgs.nixlore.dev> <140684.patch.5d9bd0452fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140684#discussion_r725676321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbde/default.nix b/pkgs/development/libraries/libbde/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, python3
> +}:
> +let
> +  datestamp = "2021-06-05";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "libbde";
> +  version = "0.pre+unstable=${datestamp}";

This version format is wrong. Upstream latest release is: ``20210605``.
