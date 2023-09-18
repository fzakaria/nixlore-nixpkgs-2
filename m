From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: add Darwin support
Date: Mon, 18 Sep 2023 12:03:37 +0000
Message-ID: <255856.rc1328621633@nixpkgs.nixlore.dev>
In-Reply-To: <255856.patch.58eb45b0fe0e@nixpkgs.nixlore.dev>
References: <255856@nixpkgs.nixlore.dev> <255856.patch.58eb45b0fe0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255856#discussion_r1328621633
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
> @@ -15,6 +15,8 @@
>  , glib
>  , gtk4
>  , libadwaita
> +, Security
> +, Foundation

```suggestion
, darwin
```

For the sake of RFC 140?
