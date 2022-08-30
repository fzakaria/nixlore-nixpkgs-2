From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-log-cabinet: init at 1.0.1
Date: Tue, 30 Aug 2022 22:06:35 +0000
Message-ID: <172735.rc958968953@nixpkgs.nixlore.dev>
In-Reply-To: <172735.patch.d2823527adaf@nixpkgs.nixlore.dev>
References: <172735@nixpkgs.nixlore.dev> <172735.patch.d2823527adaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172735#discussion_r958968953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "sphinxcontrib-log-cabinet";
> +    rev = version;
> +    sha256 = "03cxspgqsap9q74sqkdx6r6b4gs4hq6dpvx4j58hm50yfhs06wn1";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  pythonImportsCheck = [ "sphinxcontrib.log_cabinet" ];

```suggestion
  pythonImportsCheck = [ "sphinxcontrib.log_cabinet" ];
  
  doCheck = false; # no tests
```
