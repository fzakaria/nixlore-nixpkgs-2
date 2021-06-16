From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.arcam-fmj: init at 0.7.0
Date: Wed, 16 Jun 2021 08:14:21 +0000
Message-ID: <126965.rc652456896@nixpkgs.nixlore.dev>
In-Reply-To: <126965.patch.1b48bdb7031d@nixpkgs.nixlore.dev>
References: <126965@nixpkgs.nixlore.dev> <126965.patch.1b48bdb7031d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126965#discussion_r652456896
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "arcam.fmj"
> +    "arcam.fmj.client"
> +    "arcam.fmj.state"
> +    "arcam.fmj.utils"
> +  ];
> +
> +  meta = with lib; {
> +    description = "{ython library for speaking to Arcam receivers";

```suggestion
    description = "Python library for speaking to Arcam receivers";
```
