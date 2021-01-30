From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perkeep: unstable-2020-03-23 -> 0.11
Date: Sat, 30 Jan 2021 15:24:24 +0000
Message-ID: <111262.rc567260710@nixpkgs.nixlore.dev>
In-Reply-To: <111262.patch.e445d242fb7b@nixpkgs.nixlore.dev>
References: <111262@nixpkgs.nixlore.dev> <111262.patch.e445d242fb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111262#discussion_r567260710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
> @@ -11,41 +11,50 @@ let
> [...]
>  
>    meta = with lib; {
>      description = "A way of storing, syncing, sharing, modelling and backing up content (née Camlistore)";
>      homepage = "https://perkeep.org";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ cstrahan kalbasit ];
> +    maintainers = with maintainers; [ cstrahan danderson kalbasit ];
>      platforms = platforms.unix;

```suggestion
```

set by buildGoModule
