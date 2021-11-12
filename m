From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 12 Nov 2021 22:54:12 +0000
Message-ID: <135881.rc748629351@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc748624624@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc748624624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748629351
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -40,6 +40,24 @@ Used with Git. Expects `url` to a Git repo, `rev`, and `sha256`. `rev` in this c
> [...]
> +  name = "hello";
> +  src = fetchgit {
> +    url = "https://...";
> +    sparseCheckout = ''
> +      path/to/be/included
> +      another/path
> +    '';
> +    sha256 = "1111111111111111111111111111111111111111111111111111";

\* 52 0s
