From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite-unfree: 1.2.16.3 -> 1.2.40 and drop the free version
Date: Fri, 06 Jan 2023 15:12:25 +0000
Message-ID: <200202.rc1063516860@nixpkgs.nixlore.dev>
In-Reply-To: <200202@nixpkgs.nixlore.dev>
References: <200202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200202#discussion_r1063516860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -340,6 +340,12 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `diamond` package has been update from 0.8.36 to 2.0.15. See the [upstream release notes](https://github.com/bbuchfink/diamond/releases) for more details.
>  
> +- The `aseprite` package has been upgraded from 1.2.16.3 to 1.2.40. It now only

This change must be moved to 23.05 release notes.
The removal won't be backported because it is considered a breaking change.
Please do not mention exact version numbers. They could be out of date on the 23.05 release.
