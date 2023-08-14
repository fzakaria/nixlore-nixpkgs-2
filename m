From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 14 Aug 2023 15:08:42 +0000
Message-ID: <222981.rc1293604361@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1293249769@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1293249769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1293604361
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +      );
> +
> +  /*
> +  Filter a file set to only contain files matching some predicate.
> +
> +  The predicate is called with an attribute set containing these attributes:
> +
> +  - `name`: The filename

Btw note that this is the draft PR. The one ready for review is https://github.com/NixOS/nixpkgs/pull/245623
