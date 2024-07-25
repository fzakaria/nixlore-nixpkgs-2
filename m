From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 14:10:45 +0000
Message-ID: <234651.rc1691516462@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691131036@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691131036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691516462
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,184 @@
> [...]
> +        # For backward compatibility only.
> +        # TODO: Convert to throw after XX.XX branch-off.
> +        lib.warn
> +          "mkLocalDerivation: Expect specialArg under passthru."
> +          args.specialArg
> +      else
> +        (_: false);
> +  } // passthru;

Oops! Thank you for noticing the glitch!
