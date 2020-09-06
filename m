From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-picklefield: Source from Github, fix test and build
Date: Sun, 06 Sep 2020 17:22:05 +0000
Message-ID: <97300.rc484094278@nixpkgs.nixlore.dev>
In-Reply-To: <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
References: <97300@nixpkgs.nixlore.dev> <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97300#discussion_r484094278
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
> @@ -1,16 +1,25 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "15ccba592ca953b9edf9532e64640329cd47b136b7f8f10f2939caa5f9ce4287";
> +  src = fetchFromGitHub {
> +    owner = "gintas";
> +    repo = "django-picklefield";
> +    rev = "4d5e3b2995df6597d45ad59d92ead38abc5c34af";

please use official releases
```suggestion
    rev = "v${version}";
```
https://github.com/gintas/django-picklefield/releases/tag/v3.0.1
