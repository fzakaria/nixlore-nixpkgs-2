From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_headscale:_0.21.0_=E2=86=92_0.22.1?=
Date: Sun, 23 Apr 2023 21:27:45 +0000
Message-ID: <227351.rc1174655064@nixpkgs.nixlore.dev>
In-Reply-To: <227351.rc1174387536@nixpkgs.nixlore.dev>
References: <227351@nixpkgs.nixlore.dev> <227351.rc1174387536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227351#discussion_r1174655064
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = "headscale";
>      rev = "v${version}";
> -    hash = "sha256-Y4fTCEKK7iRbfijQAvYgXWVa/6TlPikXnqyBI8b990s=";
> +    sha256 = "sha256-6T4wWuhikanoQGGjVvNJak5yvgcEfhGtOmfLc2xKmms=";
>    };
>  
> -  vendorHash = "sha256-R183PDeAUnNwNV8iE3b22S5hGPJG8aZQGdENGqcPCw8=";
> +  vendorSha256 = "sha256-+JxS4Q6rTpdBwms2nkVDY/Kluv2qu2T0BaOIjfeX85M=";

@06kellyjac I pushed a PR to fix this but it was commented, there, that it's still either-or, for now: https://github.com/NixOS/nixpkgs/pull/227783#pullrequestreview-1396898784 .
