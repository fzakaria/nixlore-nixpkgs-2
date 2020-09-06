From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-picklefield: Source from Github, fix test and build
Date: Sun, 06 Sep 2020 19:05:06 +0000
Message-ID: <97300.rc484103706@nixpkgs.nixlore.dev>
In-Reply-To: <97300.rc484094278@nixpkgs.nixlore.dev>
References: <97300@nixpkgs.nixlore.dev> <97300.rc484094278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97300#discussion_r484103706
X-GitHub-Login: m1cr0man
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

Oh, I didn't realize I could batch suggestions. I've incorporated both in now.
