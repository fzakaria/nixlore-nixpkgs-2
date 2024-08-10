From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Sat, 10 Aug 2024 12:39:38 +0000
Message-ID: <225051.rc1712636488@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1700286910@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1700286910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1712636488
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,62 @@ The following is an example expression using `buildGoModule`:
> [...]
> +          }
> +        );
> +      };
> +    }
> +  );
> +  pet-vendored = pet-foo.overrideAttrs { vendorHash = null; };
> +in
> +pet-vendored

Let's avoid the confusion by removing `vendorHash = null` and leaving it as a simple example demonstrating the correct overriding approach.
