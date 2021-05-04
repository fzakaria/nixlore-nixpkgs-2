From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Tue, 04 May 2021 08:30:11 +0000
Message-ID: <120596.rc625600219@nixpkgs.nixlore.dev>
In-Reply-To: <120596.patch.dba7cdf3c691@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev> <120596.patch.dba7cdf3c691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r625600219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/restream/default.nix b/pkgs/applications/misc/remarkable/restream/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "rien";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "18z17chl7r5dg12xmr3f9gbgv97nslm8nijigd03iysaj6dhymp3";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bash ];

```suggestion
```
