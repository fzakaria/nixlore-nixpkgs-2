From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 18:01:29 +0000
Message-ID: <106845.rc544508959@nixpkgs.nixlore.dev>
In-Reply-To: <106845.patch.30bfb2f5d0a4@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.patch.30bfb2f5d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544508959
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -0,0 +1,72 @@
> [...]
> +`fetchpatch` works very similarly to `fetchurl` with the same arguments expected. It expects patch files as a source and and performs normalization on them before computing the checksum. For example it will remove comments or other unstable parts that are sometimes added by version control systems and can change over time.
> +
> +
> +Other fetcher functions allow you to add source code directly from a VCS such as subversion or git. These are mostly straightforward nambes based on the name of the command used with the VCS system. Because they give you a working repository, they act most like `fetchzip`.
> +
> +## `fetchsvn`
> +
> +    Used with Subversion. Expects `url` to a Subversion directory, `rev`, and `sha256`.

These should be unindented or they will be interpreted as source code.
