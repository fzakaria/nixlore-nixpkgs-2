From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Tue, 25 Jul 2023 12:57:32 +0000
Message-ID: <244835.rc1273502454@nixpkgs.nixlore.dev>
In-Reply-To: <244835.rc1273379255@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev> <244835.rc1273379255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#discussion_r1273502454
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  inherit (lib)
> +    last
> +    optionalString
> +    types
> +    ;
> +in
> +rec {

yeah, `makeDataWriter` is used to construct the other members of the attrset
