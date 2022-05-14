From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcshist: init at 1.04
Date: Sat, 14 May 2022 02:17:03 +0000
Message-ID: <158533.rc872914940@nixpkgs.nixlore.dev>
In-Reply-To: <158533.rc867547917@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev> <158533.rc867547917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533#discussion_r872914940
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

also, if you have a PR that fails to get attention, feel free to ping me.
I'm happy to help until you manage to get those commiters rights.
Thank you for your contributions and welcome to the community!
