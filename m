From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leafnode: 20121101 -> 20140727; leafnode1: init at 1.12
Date: Sun, 13 Aug 2023 03:02:26 +0000
Message-ID: <248394.rc1292624359@nixpkgs.nixlore.dev>
In-Reply-To: <248394.r1575606846@nixpkgs.nixlore.dev>
References: <248394@nixpkgs.nixlore.dev> <248394.r1575606846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248394#discussion_r1292624359
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/news/leafnode1/default.nix b/pkgs/servers/news/leafnode1/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  buildInputs = [ pcre2 ];
> +
> +  meta = {
> +    homepage = "https://leafnode.sourceforge.io/index.shtml";
> +    description =
> +      "Implementation of a store & forward NNTP proxy, stable release";

```suggestion
    description = "Implementation of a store & forward NNTP proxy, stable release";
```
