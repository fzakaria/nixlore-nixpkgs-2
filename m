From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 15:21:13 +0000
Message-ID: <237439.rc1313175464@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1312763713@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1312763713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1313175464
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -0,0 +1,107 @@
> [...]
> +
> +- Only top-level packages.
> +  This excludes packages for other package sets like `pkgs.pythonPackages.*`.
> +
> +  Refer to the definition and documentation of the respective package set to figure out how such packages can be declared.
> +
> +## Validation
> +

I think it's good to mention how it can be checked locally, especially with this being so new. It allows people to quickly iterate to see what's allowed and what isn't, without having to go through the order-of-magnitudes-slower CI feedback cycle.

I did slim down this section a bunch now though: [diff](https://github.com/NixOS/nixpkgs/compare/4d49c6b94cc40b4ae1afab8eb33c4f78ef9122cd..ebea45378c8d4bd2efdee343c3422509f64ca7b3#diff-a8563497765f3c15777f4e7ebdfa64a8d7ac5fa696f5e1b141bd38545d242a46L86-L107)
