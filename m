From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ymuse: 0.21 -> 0.22
Date: Thu, 12 Oct 2023 20:48:44 +0000
Message-ID: <259557.rc1357404266@nixpkgs.nixlore.dev>
In-Reply-To: <259557.patch.cca7728632a8@nixpkgs.nixlore.dev>
References: <259557@nixpkgs.nixlore.dev> <259557.patch.cca7728632a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259557#discussion_r1357404266
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ymuse/default.nix b/pkgs/applications/audio/ymuse/default.nix
> @@ -68,5 +68,7 @@ buildGoModule rec {
>      description = "GTK client for Music Player Daemon (MPD)";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ foo-dogsquared ];
> +    mainProgram = "ymuse";
> +    platforms = platforms.linux;

Was there a regression somewhere? It builds well on Darwin before this PR.
