From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 14:37:22 +0000
Message-ID: <215699.rc1103637233@nixpkgs.nixlore.dev>
In-Reply-To: <215699.rc1103394050@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.rc1103394050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103637233
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -97,6 +97,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Calling `makeSetupHook` without passing a `name` argument is deprecated.
>  
> +- Texinfo has been updated to 7.0.2
> +

I can't see anything in the changelog that would warrant a release notes entry, let alone a highlight. Keep in mind that the release notes are intended for NixOS end users, to tell them how their system might change and how to adapt. Texinfo having a major bump does not seem like something users should care about.
