From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyatome: init at 0.1.1
Date: Wed, 20 Oct 2021 11:10:38 +0000
Message-ID: <142334.rc732663703@nixpkgs.nixlore.dev>
In-Reply-To: <142334.patch.045e85bb9b7b@nixpkgs.nixlore.dev>
References: <142334@nixpkgs.nixlore.dev> <142334.patch.045e85bb9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142334#discussion_r732663703
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatome/default.nix b/pkgs/development/python-modules/pyatome/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ requests simplejson fake-useragent ];
> +
> +  pythonImportsCheck = [
> +    "pyatome"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Get your energy consumption data from Atome, a Linky-compatible device made by Total/Direct-Energie";

Opinionated change.

```suggestion
    description = "Python module to get energy consumption data from Atome";
```
