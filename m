From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sun, 11 Apr 2021 17:10:10 +0000
Message-ID: <118921.rc611218222@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610866675@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610866675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611218222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    # and the other desktop thingies
> +    install -Dm0644 -t $out/share/applications/ ${makeDesktopItem {
> +      name = "Unvanquished";
> +      desktopName = "unvanquished";
> +      exec = "daemon";
> +      icon = "unvanquished";
> +      categories = "Game;";
> +    }}/share/applications/*

Does https://github.com/NixOS/nixpkgs/blob/7248f89da2dab8bca3a9f4f11d0407d0c8e25e89/pkgs/applications/misc/dbeaver/default.nix#L74 help you?
