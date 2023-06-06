From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.findFirst`: Add tests and make lazier
Date: Tue, 06 Jun 2023 15:07:29 +0000
Message-ID: <235267.rc1219825363@nixpkgs.nixlore.dev>
In-Reply-To: <235267.rc1213470549@nixpkgs.nixlore.dev>
References: <235267@nixpkgs.nixlore.dev> <235267.rc1213470549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235267#discussion_r1219825363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -198,8 +198,28 @@ rec {
>      default:
>      # Input list
>      list:
> -    let found = filter pred list;
> -    in if found == [] then default else head found;
> +    let

Added!
