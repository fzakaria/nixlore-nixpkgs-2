From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Thu, 17 Feb 2022 20:32:40 +0000
Message-ID: <149689.rc809444630@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc767168737@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc767168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r809444630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -151,7 +151,7 @@ rec {
>  
>            _module.freeformType = mkOption {
>              # Disallow merging for now, but could be implemented nicely with a `types.optionType`

Good catch, I've removed this now!
