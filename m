From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Mon, 22 Feb 2021 17:16:51 +0000
Message-ID: <113976.rc580430207@nixpkgs.nixlore.dev>
In-Reply-To: <113976.patch.933fdc3863a8@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev> <113976.patch.933fdc3863a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#discussion_r580430207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ublock-origin/default.nix b/pkgs/tools/networking/ublock-origin/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +        rev = "98930aedf0a33b35ca65df71f99c5343a39d368c";
> +        sha256 = "1r0hh930ncslzcfk8l4hfdwhbn0yll0gy4jjwywjndnl8w54fkqv";
> +        name = "uAssets";
> +      })
> +    ];
> +    sourceRoot = "uBlock";
> +    nativeBuildInputs = [ python3 zip ];
> +    meta = {

```suggestion
    meta = with lib; {
```
