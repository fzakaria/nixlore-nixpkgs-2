From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 10:11:55 +0000
Message-ID: <218182.rc1117898659@nixpkgs.nixlore.dev>
In-Reply-To: <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev> <218182.patch.e9c3f417dd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#discussion_r1117898659
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +, setuptools
> +, pygobject3
> +, wrapGAppsHook
> +}:
> +
> +buildPythonPackage {
> +  pname = "click";
> +  version = "22-02-2023";

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

```suggestion
  version = "unstable-2023-02-22";
```
