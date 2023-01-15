From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:33:05 +0000
Message-ID: <210922.rc1070661794@nixpkgs.nixlore.dev>
In-Reply-To: <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070661794
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -602,7 +653,51 @@ pkgs.haskellPackages.shellFor {
> [...]
> +
> +When you run `haskell-language-server-wrapper` it will detect the GHC
> +version used by the project you are working on (by asking e.g. cabal or
> +stack) and pick the appropriate above mentioned binary from your path.
> +
> +Be careful when installing HLS globally and using a pinned nixpkgs for a
> +Haskell project in a `nix-shell`. If the nixpkgs versions deviate to much
> +(e.g., use different `glibc` versions) a wrapper script by HLS will try to

```suggestion
(e.g., use different `glibc` versions) the HLS wrapper script will try to
```
