From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Thu, 19 May 2022 17:23:02 +0000
Message-ID: <163062.rc877330449@nixpkgs.nixlore.dev>
In-Reply-To: <163062.patch.fa2393f03111@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.patch.fa2393f03111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r877330449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/update-pulumi-shell.nix b/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
> @@ -0,0 +1,9 @@
> +{ nixpkgs ? import ../../../.. { } }:
> +with nixpkgs;
> +mkShell {
> +  packages = [
> +    pkgs.gh
> +    # nix-prefetch-scripts

```suggestion
```
If we don't need it we can remove it.
