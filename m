From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:28:16 +0000
Message-ID: <222981.rc1230347958@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230347958
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +    _create normalised.commonBase
> +      (_unionTree
> +        (elemAt normalised.trees 0)
> +        (elemAt normalised.trees 1)
> +      );
> +
> +  /*
> +  The file containing all files from that are in any of the given file sets.

```suggestion
  The set containing all files that are in any of the given sets.
```

Also in the other comments I think we don't have to say "file set" every time. Such repetitiveness is quite a strain to read.
