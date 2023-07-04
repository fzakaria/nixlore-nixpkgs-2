From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 04 Jul 2023 11:00:06 +0000
Message-ID: <234651.rc1251871155@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1217896215@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1217896215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1251871155
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/build-helpers.chapter.md b/doc/builders/build-helpers.chapter.md
> @@ -0,0 +1,58 @@
> +# The build helpers {#chap-builders}
> +
> +A build helper is a function that produces derivations.
> +
> +:::{.warning}
> +Such a function was once called a *builder*, and is then renamed to avoid confusion with the [`builder` argument to `derivation`](https://nixos.org/manual/nix/unstable/language/derivations.html), which refers to the executable that produces the build result, or [remote builder](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html), which refers to the remote build machines.

Applied.
