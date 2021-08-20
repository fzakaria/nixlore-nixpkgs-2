From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.detect-secrets: transform to buildPythonPackage
Date: Fri, 20 Aug 2021 11:07:53 +0000
Message-ID: <134892.rc692863020@nixpkgs.nixlore.dev>
In-Reply-To: <134892.patch.df41785fcaf5@nixpkgs.nixlore.dev>
References: <134892@nixpkgs.nixlore.dev> <134892.patch.df41785fcaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134892#discussion_r692863020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1930,6 +1930,8 @@ in {
>  
>    desktop-notifier = callPackage ../development/python-modules/desktop-notifier { };
>  
> +  detect-secrets= callPackage ../development/python-modules/detect-secrets { };

```suggestion
  detect-secrets = callPackage ../development/python-modules/detect-secrets { };
```
