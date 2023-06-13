From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: init at 0.7.0
Date: Tue, 13 Jun 2023 10:27:54 +0000
Message-ID: <237506.rc1227898080@nixpkgs.nixlore.dev>
In-Reply-To: <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
References: <237506@nixpkgs.nixlore.dev> <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237506#discussion_r1227898080
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ironwail/default.nix b/pkgs/games/ironwail/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      name = "ironwail";
> +      exec = "quake";
> +      desktopName = "Ironwail";
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
