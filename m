From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Krita: 4.4.7 -> 4.4.8 + Add beta version 5.0.0-beta1
Date: Tue, 28 Sep 2021 20:52:56 +0000
Message-ID: <139476.rc717955288@nixpkgs.nixlore.dev>
In-Reply-To: <139476.patch.b20c9de95ff1@nixpkgs.nixlore.dev>
References: <139476@nixpkgs.nixlore.dev> <139476.patch.b20c9de95ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139476#discussion_r717955288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -6,15 +6,27 @@
> [...]
> +      version = "5.0.0-beta1";
> +      stable = "unstable";
> +      sha256 = "1p5l2vpsgcp4wajgn5rgjcyb8l5ickm1nkmfx8zzr4rnwjnyxdbm";
> +    } else {
> +      version = "4.4.8";
> +      stable = "stable";
> +      sha256 = "1y0d8gnxfdg5nfwk8dgx8fc2bwskvnys049napb1a9fr25bqmimw";
> +    };

Why not use the common approach like php does?
