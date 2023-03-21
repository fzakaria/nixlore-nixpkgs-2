From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Tue, 21 Mar 2023 01:34:01 +0000
Message-ID: <200951.rc1142818705@nixpkgs.nixlore.dev>
In-Reply-To: <200951.rc1021542214@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.rc1021542214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1142818705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
> [...]
> +    ]
> +  }
> +]
> +```
> +
> +Unless the returned array contains exactly one object (e.g. `[{}]`), in which case all keys can be omitted and will be determined automatically.
> +
> +In addition to the keys listed above `commitBody` key can be provided, which will append extra content to the default commit message (useful for adding changelog links). Or `commitMessage` key can override the commit message completely.

Done.
