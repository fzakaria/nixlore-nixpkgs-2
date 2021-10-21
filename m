From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursier: Rename binary to cs
Date: Thu, 21 Oct 2021 21:20:15 +0000
Message-ID: <142254.rc734054361@nixpkgs.nixlore.dev>
In-Reply-To: <142254.rc734035801@nixpkgs.nixlore.dev>
References: <142254@nixpkgs.nixlore.dev> <142254.rc734035801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142254#discussion_r734054361
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -348,6 +348,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `boot.kernelParams` now only accepts one command line parameter per string. This change is aimed to reduce common mistakes like "param = 12", which would be parsed as 3 parameters.
>  
> +- The `coursier` package's binary was renamed from `coursier` to `cs`. Completions which haven't worked for a while should now work with the renamed binary. To keep using `coursier`, you can create a shell alias.

It's breaking for anyone who uses coursier in any builds - if that was me, I would say it's important :) (I'm not using this in prod, but I do have usages of `coursier` that are impacted)
