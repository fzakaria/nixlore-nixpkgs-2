From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.django-pwa: init at 1.1.0
Date: Sun, 22 Oct 2023 15:04:29 +0000
Message-ID: <235422.rc1367921186@nixpkgs.nixlore.dev>
In-Reply-To: <235422.patch.03938279300e@nixpkgs.nixlore.dev>
References: <235422@nixpkgs.nixlore.dev> <235422.patch.03938279300e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235422#discussion_r1367921186
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pwa/default.nix b/pkgs/development/python-modules/django-pwa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preCheck
> +    ${python.interpreter} runtests.py
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Django app to include a manifest.json and Service Worker instance to enable progressive web app behavoir";
> +    homepage = "https://github.com/jazzband/django-pwa/";

```suggestion
    homepage = "https://github.com/silviolleite/django-pwa";
```
This is a dead link.
