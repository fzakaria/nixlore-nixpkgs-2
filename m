From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rl-2311 updates
Date: Wed, 11 Oct 2023 16:37:53 +0000
Message-ID: <260467.rc1355356526@nixpkgs.nixlore.dev>
In-Reply-To: <260467.rc1355311035@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev> <260467.rc1355311035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467#discussion_r1355356526
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -29,72 +29,100 @@
>  - All [ROCm](https://rocm.docs.amd.com/en/latest/) packages have been updated to 5.7.0.
>    - [ROCm](https://rocm.docs.amd.com/en/latest/) package attribute sets are versioned: `rocmPackages` -> `rocmPackages_5`.
>  
> -## New Services {#sec-release-23.11-new-services}

I think it is also confusing for non-experts to talk about new services and having in the listing things like `networking.*`, `programs.*` and `hardware.*`. Not all are services/daemons/servers.

What would make most sense then:
  - Use `New configuration modules` (after all, NixOS is a declarative OS, so non-experts should also be exposed to modules as OS configuration).
  - Separate them all into `What's new`/[`Services`, `Programs`, etc] sections.
