From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jaeles: 0.17 -> 0.17.1
Date: Fri, 14 Jul 2023 12:08:10 +0000
Message-ID: <243379.rc1263660868@nixpkgs.nixlore.dev>
In-Reply-To: <243379.rc1263616513@nixpkgs.nixlore.dev>
References: <243379@nixpkgs.nixlore.dev> <243379.rc1263616513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243379#discussion_r1263660868
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jaeles/default.nix b/pkgs/tools/security/jaeles/default.nix
> @@ -5,23 +5,24 @@
> [...]
>  
>    # Tests want to download signatures
>    doCheck = false;
>  
>    meta = with lib; {
>      description = "Tool for automated Web application testing";
>      homepage = "https://github.com/jaeles-project/jaeles";
> +    changelo = "https://github.com/jaeles-project/jaeles/releases/tag/beta-v${version}";

I prefer to stick to `${version}` instead of `${src.rev}`. I know that `nix-init` in the meantime suggests `${src.rev}` but changing `src` (happens from time to time for Python modules) forces one to update the changelog entry.

Typo fixed.
