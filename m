From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: enable tests and install a desktop file
Date: Thu, 24 Jun 2021 10:24:50 +0000
Message-ID: <127965.rc657823503@nixpkgs.nixlore.dev>
In-Reply-To: <127965.patch.eaf590d941dd@nixpkgs.nixlore.dev>
References: <127965@nixpkgs.nixlore.dev> <127965.patch.eaf590d941dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127965#discussion_r657823503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -37,6 +50,38 @@ python3.pkgs.buildPythonApplication rec {
>      )
>    '';
>  
> +  checkInputs = with python3Packages; [
> +    pytest

```suggestion
```
