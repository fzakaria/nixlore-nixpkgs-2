From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:50:56 +0000
Message-ID: <237439.rc1262993735@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262993735
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/named-hierarchy-files.nix b/pkgs/top-level/named-hierarchy-files.nix
> @@ -0,0 +1,108 @@
> +/*
> +Internal Nixpkgs file, it may be removed or changed at any point without warning
> +
> +This file contains the mapping from attribute name to the file in pkgs/by-name that contains a definition of it.
> +No validity checks are performed, instead this file is optimized for performance.

```suggestion
No validity checks are performed. Instead this file is optimized for performance.
```

```suggestion
No validity checks are performed, but instead this file is optimized for performance.
```
