From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Thu, 19 Oct 2023 18:41:31 +0000
Message-ID: <260496.rc1365966549@nixpkgs.nixlore.dev>
In-Reply-To: <260496.patch.fa9e0ddcd161@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev> <260496.patch.fa9e0ddcd161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#discussion_r1365966549
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/florimondmanca/asgi-lifespan/releases/tag//${version}";
> +    description = "Programmatically send startup/shutdown lifespan events into ASGI applications.";
> +    homepage = "https://github.com/florimondmanca/asgi-lifespan/releases/tag";

This URL gives a 404.

```suggestion
    homepage = "https://github.com/florimondmanca/asgi-lifespan/";
```
