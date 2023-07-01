From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 17:05:20 +0000
Message-ID: <239636.rc1248897692@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.fc1b58b593bf@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.fc1b58b593bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248897692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -46,30 +46,47 @@ let
> [...]
> +        --stylesheet overrides.css \
> +        --stylesheet highlightjs/mono-blue.css \
> +        --script ./highlightjs/highlight.pack.js \
> +        --script ./highlightjs/loader.js \
> +        --toc-depth 1 \
> +        --section-toc-depth 1 \
> +        manual.md \
> +        out/index.html

Inconsistent indentation.
