From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Mon, 23 May 2022 09:43:26 +0000
Message-ID: <163062.rc879241033@nixpkgs.nixlore.dev>
In-Reply-To: <163062.rc877330449@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.rc877330449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r879241033
X-GitHub-Login: teto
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

good catch
