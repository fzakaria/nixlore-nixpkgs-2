From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:16:13 +0000
Message-ID: <207420.rc1056715194@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.9086b530ff84@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.9086b530ff84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-phonenumber-field/default.nix b/pkgs/development/python-modules/django-phonenumber-field/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m django test --settings tests.settings
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A django model and form field for normalised phone numbers using python-phonenumbers";

```suggestion
    description = "A django model and form field for normalised phone numbers using python-phonenumbers";
```
