From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 02 Jun 2023 18:50:16 +0000
Message-ID: <234651.rc1214703065@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1210868016@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1210868016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1214703065
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +}@args:
> +
> +args // {
> +  inherit
> +    preferLocalBuild
> +    allowSubstitute
> +    ;
> +})

The "in Nixpkgs" part means to demonstrates its ability to keep the existing indentation.

I'll simply remove it here to make it shorter, as it is already presented in the `Recursive attribute support in builders` section of the Nixpkgs manual.
