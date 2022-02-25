From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bird: drop bird1 package & modules; hardening
Date: Fri, 25 Feb 2022 10:00:53 +0000
Message-ID: <161193.rc814633392@nixpkgs.nixlore.dev>
In-Reply-To: <161193.rc814074913@nixpkgs.nixlore.dev>
References: <161193@nixpkgs.nixlore.dev> <161193.rc814074913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161193#discussion_r814633392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -176,6 +176,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `tilp2` was removed together with its module
>  
> +- `bird1` and its module has `services.bird` as well as `services.bird6` has been removed. Upgrade to `services.bird2`.
> +

see https://github.com/NixOS/nixpkgs/pull/161193/files#diff-7b8f5c81bf510eb2bb574f1374914deebdafec8f5c001f9ea9983312438fa1e7L78
