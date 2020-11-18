From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioextensions: init at 20.11.1517005
Date: Wed, 18 Nov 2020 03:25:56 +0000
Message-ID: <103819.rc525730399@nixpkgs.nixlore.dev>
In-Reply-To: <103819.patch.9ce1ca1bd262@nixpkgs.nixlore.dev>
References: <103819@nixpkgs.nixlore.dev> <103819.patch.9ce1ca1bd262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103819#discussion_r525730399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioextensions/default.nix b/pkgs/development/python-modules/aioextensions/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "High performance functions to work with the async IO";
> +    homepage = "https://kamadorueda.github.io/aioextensions";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      kamadorueda
> +    ];

```suggestion
    maintainers = with maintainers; [ kamadorueda ];
```
