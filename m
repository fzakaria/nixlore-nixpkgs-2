From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Tue, 26 Jul 2022 01:01:19 +0000
Message-ID: <182862.rc929435251@nixpkgs.nixlore.dev>
In-Reply-To: <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929435251
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    libsecret
> +    openssl
> +    pipewire
> +    libshumate
> +  ];
> +
> +  meta = with lib; {
> +    description = "Matrix group messaging app—developement version";

```suggestion
    description = "A matrix group messaging app—developement version";
```
