From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabai: 5.0.6 -> 5.0.7
Date: Mon, 28 Aug 2023 18:22:25 +0000
Message-ID: <251789.rc1307761729@nixpkgs.nixlore.dev>
In-Reply-To: <251789.patch.87456a91ccb4@nixpkgs.nixlore.dev>
References: <251789@nixpkgs.nixlore.dev> <251789.patch.87456a91ccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251789#discussion_r1307761729
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -89,7 +89,7 @@ in
>        owner = "koekeishiya";
>        repo = "yabai";
>        rev = "v${version}";
> -      sha256 = "sha256-1/h8f1FQNHn5eVprPVd0can8XHjNyF7j4H3LSN0K8rI=";
> +      sha256 = "sha256-wFrMMiy+K+bnEeVyY3RGVZBoxiKQ69Q+Bp1xa+IcWas=";

```suggestion
      hash = "sha256-wFrMMiy+K+bnEeVyY3RGVZBoxiKQ69Q+Bp1xa+IcWas=";
```
