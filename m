From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ttop: init at 0.8.6
Date: Sun, 05 Mar 2023 12:05:50 +0000
Message-ID: <219675.rc1125653288@nixpkgs.nixlore.dev>
In-Reply-To: <219675.patch.2b1a74088b3f@nixpkgs.nixlore.dev>
References: <219675@nixpkgs.nixlore.dev> <219675.patch.2b1a74088b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219675#discussion_r1125653288
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ttop/default.nix b/pkgs/tools/system/ttop/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-2TuDaStWRsO02l8WhYLWX7vqsC0ne2adxrzqrFF9BfQ=";
> +  };
> +
> +  buildInputs = with nimPackages; [ asciigraph illwill parsetoml zippy ];
> +
> +  meta = with lib; {
> +    description = "top-like system monitoring tool";

```suggestion
    description = "Top-like system monitoring tool";
```
