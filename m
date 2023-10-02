From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 21:32:33 +0000
Message-ID: <227869.rc1343187115@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1343187115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "test_retry_exceptions_can_specify_a_delay"
> +  ]);
> +
> +  pythonImportsCheck = [ "dramatiq" ];
> +
> +  meta = with lib; {
> +    description = "Background Processing for Python 3";
> +    homepage = "https://pypi.org/project/dramatiq/";

```suggestion
    homepage = "https://github.com/Bogdanp/dramatiq";
```
The pypi page is usually not that helpful and we don't use it here
