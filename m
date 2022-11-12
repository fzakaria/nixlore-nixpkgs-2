From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TerminusDB
Date: Sat, 12 Nov 2022 21:17:42 +0000
Message-ID: <200913.rc1020807502@nixpkgs.nixlore.dev>
In-Reply-To: <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
References: <200913@nixpkgs.nixlore.dev> <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200913#discussion_r1020807502
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/terminusdb/default.nix b/pkgs/servers/nosql/terminusdb/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp terminusdb $out/bin/
> +    cp ${dashboard} -r $out/dashboard
> +  '';
> +  dontStrip = true;
> +
> +  meta = with lib; {

Add yourself as maintainer?
