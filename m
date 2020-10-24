From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Sat, 24 Oct 2020 02:24:41 +0000
Message-ID: <100653.rc511262150@nixpkgs.nixlore.dev>
In-Reply-To: <100653.rc511187810@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.rc511187810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511262150
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    webkitgtk
> +    pandoc
> +  ];
> +
> +  mesonFlags = [
> +    "--prefix=${placeholder "out"}"
> +  ];
> +

Will fix. Had not realized that, but it definitely makes sense.
