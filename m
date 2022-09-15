From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaynotificationcenter: 0.6.3 -> 0.7.1
Date: Thu, 15 Sep 2022 23:04:22 +0000
Message-ID: <191397.rc972483663@nixpkgs.nixlore.dev>
In-Reply-To: <191397.patch.3a11ea3ae4cb@nixpkgs.nixlore.dev>
References: <191397@nixpkgs.nixlore.dev> <191397.patch.3a11ea3ae4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191397#discussion_r972483663
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -18,20 +18,21 @@
> [...]
> +  version = "0.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "ErikReider";
>      repo = "SwayNotificationCenter";
>      rev = "v${version}";
> -    hash = "sha256-79Kda2Mi2r38f0J12bRm9wbHiZCy9+ojPDxwlFG8EYw=";
> +    hash = "sha256-/rLzdli+/YTfk+jQ+RhHUEzeORVnJU4KHDlOG3QCPr0=";

```suggestion
    hash = "sha256-s4yacSK5ajuq+BeGcPX+/o9wuDOcTOdZu4p8nPS8wk4=";
```
