From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:31:57 +0000
Message-ID: <210922.rc1070661692@nixpkgs.nixlore.dev>
In-Reply-To: <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070661692
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -602,7 +653,51 @@ pkgs.haskellPackages.shellFor {
> [...]
> +binaries, where ``x.x.x`` is the GHC version for which it is compiled. By
> +default, it only includes binaries for the current GHC version, to reduce
> +closure size. The closure size is large, because HLS needs to be dynamically
> +linked to work reliably. You can override the list of supported GHC versions
> +with e.g.
> +
> +```nix
> +pkgs.haskell-language-server.override { supportedGhcVersions = [ "90" "94" ]; }

Explain what those strings correspond to (i.e. the suffix after `ghc` in `haskell.compiler`).
