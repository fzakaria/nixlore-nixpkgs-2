From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 06:00:04 +0000
Message-ID: <90706.rc441985593@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441975661@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441975661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441985593
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch
> +  ];
> +
> +  preConfigure = ''
> +    cd prom
> +    export TEST=0

Agreed to the hate. I'll probably send them a PR if/when they accept the one I sent already so we can get rid of that patch which is even worse than the export.
