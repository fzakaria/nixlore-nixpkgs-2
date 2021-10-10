From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Sun, 10 Oct 2021 09:27:00 +0000
Message-ID: <140131.rc725608340@nixpkgs.nixlore.dev>
In-Reply-To: <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r725608340
X-GitHub-Login: fabaff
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

The upstream repo contains a [`tests`](https://github.com/jellyfin/mopidy-jellyfin/tree/master/tests) directory. Could you check if we can execute them by using the source from GItHub?
