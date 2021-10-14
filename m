From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 14 Oct 2021 23:08:31 +0000
Message-ID: <141650.rc729408491@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.354b24078289@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.354b24078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r729408491
X-GitHub-Login: Artturin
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

```suggestion
    homepage = "https://github.com/mbrubeck/agate";
    changelog = "https://github.com/mbrubeck/agate/blob/master/CHANGELOG.md";
```
