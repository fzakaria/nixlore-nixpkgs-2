From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Mon, 25 Jan 2021 16:34:48 +0000
Message-ID: <110787.rc563864339@nixpkgs.nixlore.dev>
In-Reply-To: <110787.rc563854173@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev> <110787.rc563854173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#discussion_r563864339
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -494,4 +494,26 @@ rec {
>    zip = builtins.trace
>      "lib.zip is deprecated, use lib.zipAttrsWith instead" zipAttrsWith;
>  
> +  /* Return the cartesian product of attribute set value combinations.

done.
