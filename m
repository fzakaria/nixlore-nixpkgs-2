From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: warn if strict reverse path filtering is in use.
Date: Fri, 06 May 2022 01:16:58 +0000
Message-ID: <170851.rc866425399@nixpkgs.nixlore.dev>
In-Reply-To: <170851.rc866424765@nixpkgs.nixlore.dev>
References: <170851@nixpkgs.nixlore.dev> <170851.rc866424765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170851#discussion_r866425399
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -768,6 +768,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `firmwareLinuxNonfree` package has been renamed to `linux-firmware`.
>  
> +- The `services.tailscale` module now warns that some of its optional

Removed. Honestly I only added it because the PR checklist asked if there were any notable changes that should go in the relnotes.
