From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner: 2.279.0 -> 2.280.1
Date: Fri, 13 Aug 2021 04:31:20 +0000
Message-ID: <133698.rc688235657@nixpkgs.nixlore.dev>
In-Reply-To: <133698.patch.b6e553eabad3@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev> <133698.patch.b6e553eabad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698#discussion_r688235657
X-GitHub-Login: Mic92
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

It's not clear to me why those have been removed.
