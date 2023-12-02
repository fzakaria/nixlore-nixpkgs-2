From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 02 Dec 2023 20:34:35 +0000
Message-ID: <234651.rc1412867082@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1412849041@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1412849041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1412867082
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -27,6 +27,10 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> +- [`lib.customisation.extendMkDerivation`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.customisation.extendMkDerivation) is introduced to help define a new build helper supporting [fixed-point argument](https://nixos.org/manual/nixpkgs/unstable#chap-build-helpers-finalAttrs) (`(finalAttrs: { ... })`) based on an existing one with such support, or add fixed-point argument suppport to existing build helpers with little expression modification.
> +
> +  See https://nixos.org/manual/nixpkgs/unstable#sec-build-helper-extendMkDerivation for detail.

oh, definitely. versioned manuals would be much better than the current stable/unstable split, but that's probably going to take a lot longer to get done than this PR :(
