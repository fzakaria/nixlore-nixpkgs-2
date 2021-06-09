From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyathena: init at 2.3.0
Date: Wed, 09 Jun 2021 10:58:22 +0000
Message-ID: <126085.rc648192803@nixpkgs.nixlore.dev>
In-Reply-To: <126085.patch.7c02bd1fae16@nixpkgs.nixlore.dev>
References: <126085@nixpkgs.nixlore.dev> <126085.patch.7c02bd1fae16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126085#discussion_r648192803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with pkgs.lib; {
> +    homepage = "https://github.com/laughingman7743/PyAthena/";
> +    license = licenses.mit;
> +    description = "Python DB API 2.0 (PEP 249) client for Amazon Athena";
> +    maintainers = with maintainers; [
> +      turion
> +    ];

```suggestion
    maintainers = with maintainers; [ turion ];
```
