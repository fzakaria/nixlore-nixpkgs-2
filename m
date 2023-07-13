From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:30:10 +0000
Message-ID: <237439.rc1262976943@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262976943
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
>  
>  Names of files and directories should be in lowercase, with dashes between words — not in camel case. For instance, it should be `all-packages.nix`, not `allPackages.nix` or `AllPackages.nix`.
>  
> -### Hierarchy {#sec-hierarchy}
> +### New top-level package hierarchy {#sec-named-hierarchy}

It's not a hierarchy anymore, because the sharding is meaningless.

```suggestion
### Name-based package directories {#sec-pkgs-by-name}
```

(edit: thanks 2xsaiko)
