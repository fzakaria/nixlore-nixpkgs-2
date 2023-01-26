From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Thu, 26 Jan 2023 14:23:10 +0000
Message-ID: <162385.rc1087915891@nixpkgs.nixlore.dev>
In-Reply-To: <162385.patch.376e9ceeadc4@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.patch.376e9ceeadc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r1087915891
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
> @@ -10,18 +10,20 @@ stdenv.mkDerivation rec {
>      hash = "sha256-IKIkqzx7YWki0L6D5WbwQiVWJfDFGdI2nsGgg212CcE=";
>    };
>  
> -  nativeBuildInputs = [
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
```
