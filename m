From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.babel: 2.9.1 -> 2.10.1
Date: Sun, 08 May 2022 19:25:47 +0000
Message-ID: <171867.rc867532207@nixpkgs.nixlore.dev>
In-Reply-To: <171867.patch.16a770391d60@nixpkgs.nixlore.dev>
References: <171867@nixpkgs.nixlore.dev> <171867.patch.16a770391d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171867#discussion_r867532207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ pytz ];
> +
> +  checkInputs = [ pytestCheckHook freezegun ];
> +
> +  doCheck = !stdenv.isDarwin;
> +
> +  meta = with lib; {
> +    homepage = "http://babel.pocoo.org/";

```suggestion
    homepage = "https://babel.pocoo.org/";
```
