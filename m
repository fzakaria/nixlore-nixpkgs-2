From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Wed, 29 Mar 2023 18:21:47 +0000
Message-ID: <222268.rc1152329606@nixpkgs.nixlore.dev>
In-Reply-To: <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.patch.c15de9948fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1152329606
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ] ++ typer.optional-dependencies.all;
> +
> +  pythonImportsCheck = [
> +    "meraki"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Provides all current Meraki dashboard API calls to interface with the Cisco Meraki cloud-managed platform.";

```suggestion
    description = "Provides all current Meraki dashboard API calls to interface with the Cisco Meraki cloud-managed platform";
```

No period at the end of descriptions. See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
