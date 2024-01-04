From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 04 Jan 2024 19:03:13 +0000
Message-ID: <234651.rc1442146812@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1440551568@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1440551568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1442146812
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +{
> +  mkLocalDerivation = callPackage ../path/to/local-derivation { };
> +}
> +```
> +
> +:::
> +
> +A wrapper of `lib.extendMkDerivation` around the original definition brings the magical `finalAttrs` to the builder:

Sure, seems OK
