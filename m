From: "jevy" <jevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 09:43:26 +0000
Message-ID: <174156.rc885430016@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885125783@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885125783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885430016
X-GitHub-Login: jevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, fetchFromGitHub
> +, sunwait
> +, wallutils
> +, rPackages
> +, pkgs
> +}:
> +
> +stdenv.mkDerivation rec {

I don't have `stdenvNoCC` in my environment. Assuming this is for a new version of Nix?
