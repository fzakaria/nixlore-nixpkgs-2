From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Sat, 23 Oct 2021 09:18:15 +0000
Message-ID: <140131.rc734947359@nixpkgs.nixlore.dev>
In-Reply-To: <140131.rc725608340@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.rc725608340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r734947359
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "aX5ynYGhTSx6Pxk7YFNaEHjbpZTxkVfHgxHm3vOkROw=";
> +  };
> +
> +  propagatedBuildInputs = [ mopidy python3Packages.unidecode python3Packages.websocket-client ];
> +
> +  # no tests implemented

I tried but without much success. Looking at them they also don't seem to be actually used and have just kinda bit rusted there for four years.
