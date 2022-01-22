From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 22 Jan 2022 19:00:12 +0000
Message-ID: <156188.rc790174479@nixpkgs.nixlore.dev>
In-Reply-To: <156188@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r790174479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
> @@ -19,4 +19,8 @@ buildPythonPackage rec {
>      maintainers = [ maintainers.mic92 ];
>      homepage = "https://github.com/lepture/flask-wtf/";
>    };
> +
> +  passthru.wtforms2 = flask_wtf.override {
> +    wtforms = wtforms.wtforms2;
> +  };

```suggestion
```
I don't think we even need this.
