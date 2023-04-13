From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 13 Apr 2023 00:20:35 +0000
Message-ID: <222981.rc1164795408@nixpkgs.nixlore.dev>
In-Reply-To: <222981.r1382282463@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.r1382282463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1164795408
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +  difference = null;
> +  /*
> +  The file set containing all files that are in the first given file set but not in the second.
> +
> +      differences a [b c] == a ∖ (b ⋃ c)
> +
> +  Type:
> +    differences :: FileSet -> [FileSet] -> FileSet

Should this exist? Also relates to the above
