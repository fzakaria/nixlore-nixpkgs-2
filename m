From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:42:11 +0000
Message-ID: <237439.rc1262986646@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262986646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
> [...]
> +```
>  
> -**Else:**
> +### Existing hierarchy {#sec-hierarchy}
>  
> -- `misc`
> +Most existing packages and non-top-level packages are currently stored in a loosely categorized hierarchy in `pkgs/` instead.
> +This hierarchy is expected to be deprecated in the future and is not being recommended anymore.

I'd say defeat the hierarchy :fist_raised:

```suggestion
Nixpkgs is in the process of moving packages to name based directories to replace the hierarchy.
```

Otherwise

```suggestion
This hierarchy is expected to be deprecated in the future and is not recommended anymore.
```
