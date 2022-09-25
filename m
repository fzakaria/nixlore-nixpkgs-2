From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 25 Sep 2022 23:05:52 +0000
Message-ID: <189674.rc979472816@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r979472816
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "seqtk";
> +    rev = "v${version}";
> +    hash = "sha256-1Hw/lnoFQumuEJg1n2C6vnWkBa+VLiEiDrosghSm360=";
> +  };
> +
> +  buildInputs = [ zlib libdeflate isa-l ];
> +
> +  makeFlags = [ "CC=cc" ]; # to avoid override in upstream's makefile

Unneeded comment.

```suggestion
  makeFlags = [ "CC=cc" ];
```
