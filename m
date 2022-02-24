From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bird: drop bird1 package & modules; hardening
Date: Thu, 24 Feb 2022 16:50:00 +0000
Message-ID: <161193.rc814074913@nixpkgs.nixlore.dev>
In-Reply-To: <161193.patch.9abf72f229f3@nixpkgs.nixlore.dev>
References: <161193@nixpkgs.nixlore.dev> <161193.patch.9abf72f229f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161193#discussion_r814074913
X-GitHub-Login: flokli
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

We should probably also add the fact bird is running as root again, so it can drop privileges, instead of running with the scary capabilities.
