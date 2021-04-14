From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Wed, 14 Apr 2021 19:05:59 +0000
Message-ID: <118921.rc613516944@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610866675@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610866675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r613516944
X-GitHub-Login: necessarily-equal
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

I think I was missing the explicit runHook calls
