From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 15 Oct 2021 08:28:24 +0000
Message-ID: <141650.rc729624806@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc729408491@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc729408491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r729624806
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -24,8 +27,8 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    meta = with lib; {
> -    homepage = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> -    changelog = "https://proxy.vulpes.one/gemini/qwertqwefsday.eu/agate.gmi";
> +    homepage = "gemini://qwertqwefsday.eu/agate.gmi";
> +    changelog = "gemini://qwertqwefsday.eu/agate.gmi";

I don't mind setting the changelog to github but if they say the homepage is the gemini page then it's the gemini page. https://github.com/mbrubeck/agate/blob/v3.1.1/README.md?plain=1#L15

I could understand requesting the GH or some other http(s) address for a photo editor but it's not weird to have a gemini page for gemini specific tools.

https://github.com/NixOS/nixpkgs/pull/111888#discussion_r570105468
