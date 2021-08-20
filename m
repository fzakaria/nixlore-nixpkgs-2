From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner: 2.279.0 -> 2.280.1
Date: Fri, 20 Aug 2021 11:09:16 +0000
Message-ID: <133698.rc692863771@nixpkgs.nixlore.dev>
In-Reply-To: <133698.rc688235657@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev> <133698.rc688235657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698#discussion_r692863771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -120,13 +120,7 @@ in
> [...]
> -      path = (with pkgs; [
> -        bash
> -        coreutils
> -        git
> -        gnutar
> -        gzip
> -      ]) ++ [
> +      path = [

This would mean that basically every github action is broken, right?
