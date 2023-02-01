From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 01 Feb 2023 20:22:41 +0000
Message-ID: <175000.rc1093693222@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.d7eb44a4210e@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.d7eb44a4210e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1093693222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1042,6 +1042,7 @@
>    ./services/search/elasticsearch.nix
>    ./services/search/hound.nix
>    ./services/search/kibana.nix
> +  ./services/search/opensearch.nix
>    ./services/search/meilisearch.nix

```suggestion
  ./services/search/meilisearch.nix
  ./services/search/opensearch.nix
```

Proper ordering.
