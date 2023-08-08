From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dataclass-wizard: init at 0.22.2
Date: Tue, 08 Aug 2023 15:05:42 +0000
Message-ID: <247421.rc1287262035@nixpkgs.nixlore.dev>
In-Reply-To: <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
References: <247421@nixpkgs.nixlore.dev> <247421.patch.a8d80cd40876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247421#discussion_r1287262035
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "date_times_with_custom_pattern"
> +    "from_dict_handles_identical_cased_json_keys"
> +  ];
> +
> +  pythonImportsCheck = [ "dataclass_wizard" ];
> +
> +  meta = with lib; {
> +    description = "This library provides a set of simple, yet elegant wizarding tools for interacting with the Python dataclasses module.";

```suggestion
    description = "A set of simple, yet elegant wizarding tools for interacting with the Python dataclasses module";
```
Please remove a trailing period and redundant expression.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
