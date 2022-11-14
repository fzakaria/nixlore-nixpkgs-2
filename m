From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Mon, 14 Nov 2022 13:27:28 +0000
Message-ID: <200951.rc1021542214@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1021542214
X-GitHub-Login: fricklerhandwerk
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

As above, this should be a list of keys, each with a description, followed by a full example of how they are used. It's much harder to read prose than skim a list, and no one really reads things when looking up information.
