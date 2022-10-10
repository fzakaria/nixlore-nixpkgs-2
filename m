From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Mon, 10 Oct 2022 20:25:43 +0000
Message-ID: <195371.rc991617620@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc991545109@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc991545109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r991617620
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qtgreet/default.nix b/pkgs/os-specific/linux/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAtrrs: {
> +  pname = "qtgreet";
> +  version = "unstable-2022-01-24"; # Couldn't get 1.0.0 to build
> +
> +  src = fetchFromGitLab {
> +    owner = "marcusbritanicus";
> +    repo = finalAtrrs.pname;

Did not know that, just saw it as the common way of doing things, the more you know
