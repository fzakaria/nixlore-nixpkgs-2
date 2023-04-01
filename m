From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 01 Apr 2023 18:21:16 +0000
Message-ID: <224248.rc1155152350@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1155147229@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1155147229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155152350
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +     comment = meta.description;
> +     type = "Application";
> +     categories = [ "Game" "LogicGame" ];
> +     startupNotify = false;
> +   };
> +
> +   postFixup = ''
> +     install -Dm644 ${./hex-a-hop.png} $out/share/icons/${pname}.png

~Nevermind, it is in the source, it's a bmp~ (actually, no, it's a different image )
