From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Mon, 17 May 2021 16:53:38 +0000
Message-ID: <122958.rc633699386@nixpkgs.nixlore.dev>
In-Reply-To: <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r633699386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ruamel_yaml
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/bkyml/";

```suggestion
    homepage = "https://github.com/joscha/bkyml";
```
