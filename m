From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Thu, 23 Feb 2023 23:04:40 +0000
Message-ID: <217847.rc1116338477@nixpkgs.nixlore.dev>
In-Reply-To: <217847.patch.3f4b2c4334ef@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev> <217847.patch.3f4b2c4334ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847#discussion_r1116338477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytapo/default.nix b/pkgs/development/python-modules/pytapo/default.nix
> @@ -2,25 +2,34 @@
> [...]
>      inherit pname version;
> -    hash = "sha256-LW14uDQBqIVsigOzO0bNTpjY7Fk0IWAeDMPEuWM/nOo=";
> +    hash = "sha256-SV9jj4N+6ggvYTz96iAiI4T7GikgGpDzFo4gIOYETU0=";
>    };
>  
> +  buildInputs = [
> +    mypy
> +  ];

```suggestion
```
