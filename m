From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Fri, 30 Jul 2021 11:59:40 +0000
Message-ID: <113185.rc679870027@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r679870027
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "libreddit";
> +  version = "0.10.1";

```suggestion
  version = "0.14.9";
```
with `src.sha256 = "1z3qhlf0i4s3jqh0dml75912sikdvv2hxclai4my6wryk78v6099";` and `cargoSha256 = "0qdxhj9i3rhhnyla2glb2b45c51kyam8qg0038banwz9nw86jdjf";`

I was unable to build 0.14.10 or after as Rust compiler is throwing `or-patterns syntax is experimental`.
