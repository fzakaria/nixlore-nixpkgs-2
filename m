From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dataclass-wizard: init at 0.22.2
Date: Tue, 08 Aug 2023 15:00:42 +0000
Message-ID: <247421.rc1287255445@nixpkgs.nixlore.dev>
In-Reply-To: <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
References: <247421@nixpkgs.nixlore.dev> <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247421#discussion_r1287255445
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    inherit (passthru.optional-dependencies) all;
> +  });
> +
> +  passthru.optional-dependencies = {
> +    all = [
> +      pytimeparse
> +      pyyaml
> +    ];

```suggestion
    timedelta = [
      pytimeparse
    ];
    yaml = [
      pyyaml
    ];
```
https://github.com/rnag/dataclass-wizard/blob/e3fe0760422613eaf79e0236840a50f27caec064/setup.py#L75-L78
