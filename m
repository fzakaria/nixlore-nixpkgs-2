From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add graphite-cli package
Date: Thu, 19 Jan 2023 18:40:52 +0000
Message-ID: <211604.rc1081676133@nixpkgs.nixlore.dev>
In-Reply-To: <211604.r1262387381@nixpkgs.nixlore.dev>
References: <211604@nixpkgs.nixlore.dev> <211604.r1262387381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211604#discussion_r1081676133
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/graphite-cli/default.nix b/pkgs/development/tools/graphite-cli/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +  nodePackages = pkgs.callPackage ./node_packages { };
> +  graphite-cli = nodePackages."@withgraphite/graphite-cli";
> +in
> +graphite-cli // {
> +  meta = graphite-cli.meta // {
> +    name = "graphite-cli";
> +    license = "AGPL";
> +    description = "Graphite is a fast, simple code review platform designed for engineers who want to write and review smaller pull requests, stay unblocked, and ship faster.";

```suggestion
    description = "Fast, simple code review platform designed for engineers who want to write and review smaller pull requests, stay unblocked, and ship faster";
```

According to Contributing.md
