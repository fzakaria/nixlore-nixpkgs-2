From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Tue, 26 Jul 2022 01:51:21 +0000
Message-ID: <182862.rc929454329@nixpkgs.nixlore.dev>
In-Reply-To: <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929454329
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    libsecret
> +    openssl
> +    pipewire
> +    libshumate
> +  ];
> +
> +  meta = with lib; {
> +    description = "A matrix group messaging app—developement version";

There's an extra `e` in development. Plus, Fractal stable uses `Matrix group...`, so maybe we should just keep that, or change stable so they're consistent?

```suggestion
    description = "A matrix group messaging app (development version)";
```
