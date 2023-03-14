From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 14 Mar 2023 23:40:41 +0000
Message-ID: <210423.rc1136357549@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1136332531@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1136332531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1136357549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +165,105 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    => true
> +  */
> +  hasProperPrefix =
> +    # The potential path prefix
> +    prefix:
> +    # The path that that might start with the given prefix
> +    path:
> +    let

Seems to work!
