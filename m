From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: 0.4.1 -> 0.7.1
Date: Sat, 15 Jan 2022 04:40:58 +0000
Message-ID: <155027.rc785270460@nixpkgs.nixlore.dev>
In-Reply-To: <155027.patch.369764ce1bb2@nixpkgs.nixlore.dev>
References: <155027@nixpkgs.nixlore.dev> <155027.patch.369764ce1bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155027#discussion_r785270460
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waypoint/default.nix b/pkgs/applications/networking/cluster/waypoint/default.nix
> @@ -77,7 +76,7 @@ buildGoModule rec {
>        through a consistent and repeatable workflow.
>      '';
>      license = licenses.mpl20;
> -    maintainers = with maintainers; [ winpat jk ];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ winpat jk techknowlogick ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

Maybe we don't need to set this if default platforms work (#153464).
