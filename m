From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:41:19 +0000
Message-ID: <241537.rc1257391289@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.0e3349d5486c@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.0e3349d5486c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257391289
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-DAzmobw+c29Pt/URGO3bWXHBxgu9bDHhdTUBE9QJDe4=";
> +  };
> +
> +  prePatch = ''
> +    rm qasync/_windows.py # Ignoring it is not taking effect and it will not be used on Linux
> +  '';
> +
> +  nativeBuildInputs = [ pytest ];

```suggestion
```
