From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 02 Dec 2023 20:30:09 +0000
Message-ID: <234651.rc1412866426@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1412849041@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1412849041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1412866426
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -27,6 +27,10 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> +- [`lib.customisation.extendMkDerivation`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.customisation.extendMkDerivation) is introduced to help define a new build helper supporting [fixed-point argument](https://nixos.org/manual/nixpkgs/unstable#chap-build-helpers-finalAttrs) (`(finalAttrs: { ... })`) based on an existing one with such support, or add fixed-point argument suppport to existing build helpers with little expression modification.
> +
> +  See https://nixos.org/manual/nixpkgs/unstable#sec-build-helper-extendMkDerivation for detail.

Ideally, `https://nixos.org/manual/nixpkgs/24.05` should redirects to `https://nixos.org/manual/nixpkgs/unstable` before the branch-off, and the manual URLs inside the release note should all be versioned. This way, we'll always get relevant links before and after a release.

Currently, https://nixos.org/manual/nixpkgs/24.05 simply complains "Not Found".
