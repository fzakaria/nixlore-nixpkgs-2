From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 01 Feb 2021 19:19:14 +0000
Message-ID: <107268.rc568077589@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r568077589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +in
> +buildPythonPackage rec {
> +  version = "2020.09.3";
> +  pname = "rdkit";
> +
> +  src =
> +    let
> +      versionTag = stdenv.lib.replaceStrings [ "." ] [ "_" ] version;

```suggestion
      versionTag = lib.replaceStrings [ "." ] [ "_" ] version;
```
