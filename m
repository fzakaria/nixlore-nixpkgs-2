From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netease-music-tui: 0.1.2 -> 0.1.3
Date: Mon, 05 Apr 2021 04:57:33 +0000
Message-ID: <118293.rc606918577@nixpkgs.nixlore.dev>
In-Reply-To: <118293.patch.09c4118ffab3@nixpkgs.nixlore.dev>
References: <118293@nixpkgs.nixlore.dev> <118293.patch.09c4118ffab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118293#discussion_r606918577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-music-tui/default.nix b/pkgs/applications/audio/netease-music-tui/default.nix
> @@ -2,21 +2,21 @@
> [...]
>  
>    cargoPatches = [ ./cargo-lock.patch ];
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ alsaLib openssl ];
>  
> -  cargoSha256 = "1kfbnwy3lkbhz0ggxwr5n6qd1plipkr1ycr3z2r7c0amrzzbkc7l";
> +  cargoSha256 = "1p6z7p4z5kmsf12yfhxf84zzvkfsx0f1wl6mq5h0bsasdcba6v7s";

```suggestion
  cargoSha256 = "0f06wc7h2zjipifvxsskxvihjf6mykrjrm7yk0zf98ra079bc9g9";
```
