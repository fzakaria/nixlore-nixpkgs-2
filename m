From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-recaptcha: init at 3.0.0
Date: Sat, 10 Dec 2022 02:07:42 +0000
Message-ID: <192151.rc1044947222@nixpkgs.nixlore.dev>
In-Reply-To: <192151.patch.22af6a3165a0@nixpkgs.nixlore.dev>
References: <192151@nixpkgs.nixlore.dev> <192151.patch.22af6a3165a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192151#discussion_r1044947222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recaptcha/default.nix b/pkgs/development/python-modules/django-recaptcha/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  doCheck = false; # Requires ReCaptcha account
> +
> +  meta = with lib; {
> +    description = "Django reCAPTCHA form field/widget integration app.";
> +    homepage = "https://github.com/torchbox/django-recaptcha";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [];

maintainers must be set
