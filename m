From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swagger-ui-py: init at 0.3.0
Date: Fri, 06 Nov 2020 14:12:19 +0000
Message-ID: <102996.rc518776088@nixpkgs.nixlore.dev>
In-Reply-To: <102996.patch.864e492091b3@nixpkgs.nixlore.dev>
References: <102996@nixpkgs.nixlore.dev> <102996.patch.864e492091b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102996#discussion_r518776088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swagger-ui-py/default.nix b/pkgs/development/python-modules/swagger-ui-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  meta = with lib; {
> +      description = "Swagger UI for Python web framework, such as Tornado, Flask, Quart, aiohttp, Sanic and Falcon.";
> +      hompage = "https://github.com/PWZER/swagger-ui-py";
> +      license = with licenses; [mit];
> +      maintainers = with maintainers; [PWZER];

```suggestion
      license = licenses.mit;
      maintainers = with maintainers; [ PWZER ];
```
