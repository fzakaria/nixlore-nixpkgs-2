From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 03 Dec 2024 19:22:12 +0000
Message-ID: <234651.rc1868272037@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1866213523@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1866213523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1868272037
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +
> +  # No need of `args //` here.
> +  # The whole set of input arguments is passed in advance.
> +  {
> +    # Attributes to update
> +    inherit preferLocalBuild allowSubstitute;
> +  }
> +)

IIRC, they were formatted with nixfmt-rfc-style months ago. The formatter may have changed a bit. I'll format it again.
