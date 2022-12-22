From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mkdocs-same-dir
Date: Thu, 22 Dec 2022 00:53:26 +0000
Message-ID: <203757.rc1054983767@nixpkgs.nixlore.dev>
In-Reply-To: <203757.patch.b0c0d3d6d3cb@nixpkgs.nixlore.dev>
References: <203757@nixpkgs.nixlore.dev> <203757.patch.b0c0d3d6d3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203757#discussion_r1054983767
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -499,6 +499,8 @@ In addition to numerous new and upgraded packages, this release includes the fol
>  
>  - [merecat](https://troglobit.com/projects/merecat/), a small and easy HTTP server based on thttpd. Available as [services.merecat](#opt-services.merecat.enable)
>  
> +- [mkdocs-same-dir](https://oprypin.github.io/mkdocs-same-dir), a Python plugin for mkdocs to allow placing `mkdocs.yml` in the same directory as documentation.

This is not a NixOS module AFAIK, it should not go in the release notes
