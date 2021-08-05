From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Thu, 05 Aug 2021 14:19:49 +0000
Message-ID: <132325.rc683498709@nixpkgs.nixlore.dev>
In-Reply-To: <132325.patch.b2d4ec432315@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev> <132325.patch.b2d4ec432315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#discussion_r683498709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -35,73 +36,102 @@
> [...]
>      };
> -    cmark = fetch {
> -      repo = "swift-cmark";
> -      sha256 = "079smm79hbwr06bvghd2sb86b8gpkprnzlyj9kh95jy38xhlhdnj";
> +    argumentParser = fetchFromGitHub {
> +      owner = "apple";
> +      repo = "swift-argument-parser";
> +      rev = "${swiftArgumentParserVersion}";

```suggestion
      rev = swiftArgumentParserVersion;
```
