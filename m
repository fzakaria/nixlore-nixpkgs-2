From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 10 Apr 2021 10:55:06 +0000
Message-ID: <118921.rc611030034@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610866675@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610866675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611030034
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

I tried searching for some copyDesktopItems documentation, but could not find any. So I tried to have a look at examples, but unfortunately I can't get it to work. There is no desktop file in the derivation anymore.
