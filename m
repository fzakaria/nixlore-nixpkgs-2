From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add section about fake user data
Date: Wed, 16 Oct 2024 18:17:29 +0000
Message-ID: <154065.rc1803592724@nixpkgs.nixlore.dev>
In-Reply-To: <154065.patch.5de2ea4c3844@nixpkgs.nixlore.dev>
References: <154065@nixpkgs.nixlore.dev> <154065.patch.5de2ea4c3844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154065#discussion_r1803592724
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -495,6 +495,24 @@ Let's say Man-in-the-Middle (MITM) sits close to your network. Then instead of f
>  
>  - `https://` URLs are not secure in method 5. When obtaining hashes with fake hash method, TLS checks are disabled. So refetch source hash from several different networks to exclude MITM scenario. Alternatively, use fake hash method to make Nix error, but instead of extracting hash from error, extract `https://` URL and prefetch it with method 1.
>  
> +## Using fake user data for download {#sec-fake-data}
> +
> +Some software require user data like name and address to download it. When it does not matter which data we put in, we can use this fake data.

```suggestion
Some software downloads require user data, such as name or address. When possible, the following data should be used:
```

Fixes grammar
