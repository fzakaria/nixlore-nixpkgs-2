From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcshist: init at 1.04
Date: Mon, 09 May 2022 09:52:57 +0000
Message-ID: <158533.rc867837849@nixpkgs.nixlore.dev>
In-Reply-To: <158533.rc867547917@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev> <158533.rc867547917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533#discussion_r867837849
X-GitHub-Login: SuperSandro2000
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

Because that archive has no version and is not reproducible. 

@happysalada This is not a stylistic change which can be simple ignored.
