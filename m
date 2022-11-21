From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subunit, python310Packages.subunit: 1.4.0 -> 1.4.2
Date: Mon, 21 Nov 2022 01:23:52 +0000
Message-ID: <201890.rc1027395816@nixpkgs.nixlore.dev>
In-Reply-To: <201890.patch.89987638fa59@nixpkgs.nixlore.dev>
References: <201890@nixpkgs.nixlore.dev> <201890.patch.89987638fa59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201890#discussion_r1027395816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -10,29 +10,43 @@
> [...]
>    propagatedBuildInputs = [ testtools ];
>  
> -  checkInputs = [ testscenarios hypothesis fixtures pytest unittest2 ];
> +  checkInputs = [
> +    testscenarios
> +    hypothesis
> +    fixtures
> +    pytest

```suggestion
    pytestCheckHook
```
