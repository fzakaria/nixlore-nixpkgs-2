From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-ordered-model: init at 3.7.4
Date: Thu, 27 Jul 2023 06:28:35 +0000
Message-ID: <245371.rc1275789237@nixpkgs.nixlore.dev>
In-Reply-To: <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
References: <245371@nixpkgs.nixlore.dev> <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245371#discussion_r1275789237
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ordered-model/default.nix b/pkgs/development/python-modules/django-ordered-model/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ${python.interpreter} -m django test --settings tests.settings
> +    runHook postCheck
> +  '';
> +
> +  pythonImportsCheck = [ "ordered_model" ];
> +
> +  meta = with lib; {
> +    description = "Allow models to be ordered and provide a simple admin interface for reordering them.";

```suggestion
    description = "Allow models to be ordered and provide a simple admin interface for reordering them";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
