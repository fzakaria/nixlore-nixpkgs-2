From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Mon, 11 Sep 2023 18:58:00 +0000
Message-ID: <253610.rc1321957565@nixpkgs.nixlore.dev>
In-Reply-To: <253610@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1321957565
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zeronsd/default.nix b/pkgs/servers/zeronsd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-TL0bgzQgge6j1SpZCdxv/s4pBMSg4/3U5QisjkVE6BE=";
> +  };
> +
> +  cargoHash = "sha256-WGap0j90obpJHiMNokCWg0Q3xIAqwvmiESg9NVnFMKE=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustfmt

Don't you add this twice by setting both the environment variable and adding it here?
