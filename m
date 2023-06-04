From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 04 Jun 2023 01:17:51 +0000
Message-ID: <167249.rc1216020860@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1216020860
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
> +    license = with licenses; [ mit ];
> +    homepage = "https://github.com/benbusby/whoogle-search";
> +    maintainers = with maintainers; [ seberm ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/benbusby/whoogle-search";
    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ seberm ];
  };
```
