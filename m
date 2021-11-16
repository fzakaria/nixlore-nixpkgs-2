From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: remove myself as maintainer
Date: Tue, 16 Nov 2021 22:36:21 +0000
Message-ID: <146314.rc750717216@nixpkgs.nixlore.dev>
In-Reply-To: <146314.patch.b8df591eb67c@nixpkgs.nixlore.dev>
References: <146314@nixpkgs.nixlore.dev> <146314.patch.b8df591eb67c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146314#discussion_r750717216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -202,7 +202,7 @@ let
>          changelog = "https://github.com/openzfs/zfs/releases/tag/zfs-${version}";
>          license = licenses.cddl;
>          platforms = platforms.linux;
> -        maintainers = with maintainers; [ hmenke jcumming jonringer wizeman fpletz globin mic92 ];
> +        maintainers = with maintainers; [ hmenke jcumming jonringer wizeman fpletz globin ];

I don't think @fpletz and @globin maintaining really anymore.

```suggestion
        maintainers = with maintainers; [ hmenke jcumming jonringer wizeman ];
```
