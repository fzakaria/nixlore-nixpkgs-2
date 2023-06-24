From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxp: fix shell completion generation
Date: Sat, 24 Jun 2023 12:38:08 +0000
Message-ID: <239493.rc1240757723@nixpkgs.nixlore.dev>
In-Reply-To: <239493.rc1240557331@nixpkgs.nixlore.dev>
References: <239493@nixpkgs.nixlore.dev> <239493.rc1240557331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239493#discussion_r1240757723
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxp/default.nix b/pkgs/tools/misc/tmuxp/default.nix
> @@ -16,7 +16,10 @@ pypkgs.buildPythonApplication rec {
>    # No tests in archive
>    doCheck = false;
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    pypkgs.shtab

Fixed.
