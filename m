From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 31 Oct 2021 08:16:31 +0000
Message-ID: <143654.rc739774561@nixpkgs.nixlore.dev>
In-Reply-To: <143654.rc739236287@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.rc739236287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739774561
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -149,7 +220,7 @@ _EOF
>        CLI - `HandbrakeCLI`
>        GTK GUI - `ghb`
>      '';
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;
>      maintainers = with maintainers; [ Anton-Latukha wmertens ];

I'm already tagged as maintainer for too many things as it currently stands. This was a drive-by update as part of my attempt to leave things slightly nicer.
