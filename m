From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Fri, 24 Jun 2022 14:30:38 +0000
Message-ID: <178312.rc906122958@nixpkgs.nixlore.dev>
In-Reply-To: <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.patch.477578e8e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r906122958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscpy/default.nix b/pkgs/development/python-modules/oscpy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  pythonImportsCheck = [ "oscpy" ];
> +
> +  meta = with lib; {
> +    description = "A modern implementation of OSC for python2/3";
> +    license = licenses.mit;
> +    homepage = "https://github.com/kivy/oscpy";
> +    maintainers = [ maintainers.setthemfree ];

```suggestion
    maintainers = [ maintainers.yurkobb ];
```
