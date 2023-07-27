From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Thu, 27 Jul 2023 06:48:49 +0000
Message-ID: <245412.rc1275806514@nixpkgs.nixlore.dev>
In-Reply-To: <245412.patch.058721960fd0@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev> <245412.patch.058721960fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#discussion_r1275806514
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/busylight/default.nix b/pkgs/development/python-modules/busylight/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "JnyJny";
> +    repo = "busylight";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-nNfDieUdWN+eVAh8+99POsvYawnX3pAOazLIue0p9ao=";
> +  };
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
ditto
