From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn if strict reverse path filtering is in use.
Date: Fri, 06 May 2022 01:14:40 +0000
Message-ID: <170851.rc866424765@nixpkgs.nixlore.dev>
In-Reply-To: <170851@nixpkgs.nixlore.dev>
References: <170851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170851#discussion_r866424765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -768,6 +768,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `firmwareLinuxNonfree` package has been renamed to `linux-firmware`.
>  
> +- The `services.tailscale` module now warns that some of its optional

We don't really need this entry, the changelog is already to long. People that are affected by this will see the warning and things where already half broken for a longer time before.
