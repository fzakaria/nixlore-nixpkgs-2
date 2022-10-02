From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: fix dependencies
Date: Sun, 02 Oct 2022 17:08:41 +0000
Message-ID: <178402.rc985268498@nixpkgs.nixlore.dev>
In-Reply-To: <178402.patch.ef9dcb413494@nixpkgs.nixlore.dev>
References: <178402@nixpkgs.nixlore.dev> <178402.patch.ef9dcb413494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178402#discussion_r985268498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -13,6 +13,7 @@ let
>            inherit version;
>            sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
>          };
> +        checkPhase = ":";

```suggestion
        doCheck = false;
```
