From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pallets-sphinx-theme: init at 2.0.2
Date: Fri, 26 Aug 2022 11:21:02 +0000
Message-ID: <172731.rc955941970@nixpkgs.nixlore.dev>
In-Reply-To: <172731.r1086808865@nixpkgs.nixlore.dev>
References: <172731@nixpkgs.nixlore.dev> <172731.r1086808865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172731#discussion_r955941970
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-pallets-theme/default.nix b/pkgs/development/python-modules/sphinx-pallets-theme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ packaging sphinx ];
> +
> +  pythonImportsCheck = [ "pallets_sphinx_themes" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pallets/pallets-sphinx-themes/";

```suggestion
    homepage = "https://github.com/pallets/pallets-sphinx-themes";
```
