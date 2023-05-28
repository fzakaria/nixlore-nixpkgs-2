From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamp: init at 2.2.07
Date: Sun, 28 May 2023 16:09:39 +0000
Message-ID: <234613.rc1208587070@nixpkgs.nixlore.dev>
In-Reply-To: <234613.patch.43d042cea24c@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev> <234613.patch.43d042cea24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613#discussion_r1208587070
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/flamp/default.nix b/pkgs/applications/radio/flamp/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/fldigi/flamp";
> +    rev = "v2.2.07";
> +    sha256 = "sha256-BnKL1iwaw1iJC5qcGCvdMr461n0BSYxk61dbAnhpz2c=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];

```suggestion
  nativeBuildInputs = [
    autoreconfHook
    pkg-config
  ];
```
One item per line is preferred.
