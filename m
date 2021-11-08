From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 08 Nov 2021 16:33:51 +0000
Message-ID: <141650.rc744897308@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc744888620@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc744888620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r744897308
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -23,9 +23,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) agate; };
> +
>    meta = with lib; {
> -    homepage = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> -    changelog = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> +    homepage = "gemini://qwertqwefsday.eu/agate.gmi";

We went over this previously where I put this proxy for you and then it died.

They put their homepage as this gemini address so I insist it stays
It is not weird to expect someone looking at gemini servers to have a gemini client.
There are also ftp links and as mentioned previously a gopher link
