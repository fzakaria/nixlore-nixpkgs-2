From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.webargs: init at 6.1.0
Date: Wed, 09 Jun 2021 10:48:02 +0000
Message-ID: <91703.rc648186228@nixpkgs.nixlore.dev>
In-Reply-To: <91703.patch.08ab3757159c@nixpkgs.nixlore.dev>
References: <91703@nixpkgs.nixlore.dev> <91703.patch.08ab3757159c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91703#discussion_r648186228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pyramid
> +    falcon
> +    aiohttp
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "Declarative parsing and validation of HTTP request objects, with built-in support for popular web frameworks";

```suggestion
    description = "Declarative parsing and validation of HTTP request objects, with built-in support for popular web frameworks";
```
