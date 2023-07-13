From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:38:45 +0000
Message-ID: <237439.rc1262983804@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1227314655@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1227314655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262983804
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
> [...]
> +```nix
> +  libfoo = callPackage ../unit/li/libfoo/package.nix {
> +    libbar = libbar_2;
> +  };
> +```
>  
> -**Else:**
> +### Existing hierarchy {#sec-hierarchy}

It is fair, but it's also rather odd not document the current state of things. I think we should keep and get rid of it when it's gone.

Undocumenting is not a good strategy, and effort is also not an argument anymore.

```suggestion
### Category based package hierarchy {#sec-package-hierarchy}
```
