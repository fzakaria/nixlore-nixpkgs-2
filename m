From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcshist: init at 1.04
Date: Tue, 10 May 2022 08:37:48 +0000
Message-ID: <158533.rc868973668@nixpkgs.nixlore.dev>
In-Reply-To: <158533.rc867547917@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev> <158533.rc867547917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533#discussion_r868973668
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "rcshist";
> +  version = "1.04";
> +
> +  src = fetchurl {
> +    url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";

My bad for missing this!

@KAction how do you feel about making the change ? If for any reason you can't, no worries, just let me know and I will do it myself.
