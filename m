From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Wed, 04 Oct 2023 16:35:04 +0000
Message-ID: <258834.rc1346166508@nixpkgs.nixlore.dev>
In-Reply-To: <258834.rc1344692513@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev> <258834.rc1344692513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1346166508
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/bit-representation.nix b/lib/bit-representation.nix
> @@ -0,0 +1,106 @@
> [...]
> +      a = 10;
> +      b = 11;
> +      c = 12;
> +      d = 13;
> +      e = 14;
> +      f = 15;
> +    };
> +  };

It can be standarized to be uppercase. Right now I am lowercasing all text before splitting into chars.

BTW why not keep it this way? It's shorter and the bigger charsets are just supersets of the smaller ones.
