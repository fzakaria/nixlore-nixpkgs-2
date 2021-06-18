From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.webargs: init at 6.1.0
Date: Fri, 18 Jun 2021 06:49:33 +0000
Message-ID: <91703.rc654183298@nixpkgs.nixlore.dev>
In-Reply-To: <91703.rc648186228@nixpkgs.nixlore.dev>
References: <91703@nixpkgs.nixlore.dev> <91703.rc648186228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91703#discussion_r654183298
X-GitHub-Login: cript0nauta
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

Done. BTW, I used nixfmt to format this file, that's why it had an extra linebreak.
