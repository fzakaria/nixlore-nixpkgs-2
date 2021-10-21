From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 5.3.5 -> 5.4.1
Date: Thu, 21 Oct 2021 20:42:11 +0000
Message-ID: <142280.rc734031376@nixpkgs.nixlore.dev>
In-Reply-To: <142280.patch.b5780d4d3919@nixpkgs.nixlore.dev>
References: <142280@nixpkgs.nixlore.dev> <142280.patch.b5780d4d3919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142280#discussion_r734031376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pspg/default.nix b/pkgs/tools/misc/pspg/default.nix
> @@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd2;
>      platforms = platforms.unix;
>      maintainers = [ maintainers.jlesquembre ];
> +    mainProgram = "pspg";

This should be the default.
