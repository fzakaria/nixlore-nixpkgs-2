From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:35:29 +0000
Message-ID: <191532.rc978588667@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.f0b2aba79ca4@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.f0b2aba79ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978588667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/html-text/default.nix b/pkgs/development/python-modules/html-text/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-jw/hpz0QfcgP5OEJcmre0h1OzOfpPtaROxHm+YUqces=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    lxml
> +  ];
> +
> +  doCheck = true;

Checks are implicitly enabled in python packages.

```suggestion
```
