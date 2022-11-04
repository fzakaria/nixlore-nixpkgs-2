From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.2.4 -> 4.3.0
Date: Fri, 04 Nov 2022 12:29:41 +0000
Message-ID: <197075.rc1013967835@nixpkgs.nixlore.dev>
In-Reply-To: <197075.patch.6a20958e75b1@nixpkgs.nixlore.dev>
References: <197075@nixpkgs.nixlore.dev> <197075.patch.6a20958e75b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197075#discussion_r1013967835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -37,7 +37,107 @@ buildGoModule rec {
> [...]
> +        [[starter-kits.javascript]]
> +        name = "Queuing / Waiting room (JS)"
> +        description = "Park your users in a virtual queue to reduce the demand on your origins during peak times."
> +        path = "https://github.com/fastly/compute-starter-kit-javascript-queue"
> +      '';
> +    };
> +  in ''
> +    cp ${cliConfigToml} ./pkg/config/config.toml

```suggestion
    ln -s ${cliConfigToml} ./pkg/config/config.toml
```
