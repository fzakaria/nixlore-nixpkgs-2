From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 03 Jan 2024 19:08:25 +0000
Message-ID: <234651.rc1440828249@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1440558072@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1440558072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1440828249
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> +# Fixed-point arguments of build helpers {#chap-build-helpers-finalAttrs}
> +
> +As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +A build helper like this is said to accept **fixed-point arguments**.

> FWIW, the documentation currently calls those functions “explicitly recursive attribute sets” rather than “fixed-point functions/arguments.” I believe it would be better to be consistent, whichever term is preferred.

IIRC, we intentionally avoid the wording "recursive attribute set", as it refers to [recursive set  (`rec { ... }`)](https://nixos.org/manual/nix/stable/language/constructs.html?highlight=rec#recursive-sets), a Nix language feature and [an anti-pattern](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) we try to replace.

The new name "fixed-point arguments" is decided here: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1368098933

> Of course, the prefered wording should be uniformized across the documentation (or at least across the new text in this PR)

I thought I had replaced them all in #262648. Is there something I forgot to change?
