From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sun, 11 Apr 2021 23:48:21 +0000
Message-ID: <119038.rc611263812@nixpkgs.nixlore.dev>
In-Reply-To: <119038.rc611048989@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev> <119038.rc611048989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611263812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      name = "bisq-deps";
> +      dontUnpack = true;
> +
> +      installPhase = ''
> +        mkdir $out
> +
> +        for p in ${toString d}; do
> +          ${rsync}/bin/rsync -a $p/ $out/

I need more details if I should help you but I am pretty sure cp will work here but you maybe need to try with ``./`` or ``/`` a bit.
