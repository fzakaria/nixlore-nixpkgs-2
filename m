From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonfire-nvr: init at 0.7.6
Date: Fri, 07 Nov 2025 16:28:53 +0000
Message-ID: <243261.rc2504454806@nixpkgs.nixlore.dev>
In-Reply-To: <243261.rc1434611593@nixpkgs.nixlore.dev>
References: <243261@nixpkgs.nixlore.dev> <243261.rc1434611593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243261#discussion_r2504454806
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/moonfire-nvr/default.nix b/pkgs/misc/moonfire-nvr/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  buildInputs = [
> +    ncurses
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/ui
> +    ln -s ${ui} $out/lib/ui

I made a fix for this at: https://github.com/NixOS/nixpkgs/pull/459504
