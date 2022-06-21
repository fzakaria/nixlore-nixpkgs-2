From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Tue, 21 Jun 2022 22:51:44 +0000
Message-ID: <178507.rc903132082@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r903132082
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -10,5 +10,10 @@ stdenv.mkDerivation {
>    installPhase = ''
>      mkdir -p $out/Applications
>      cp -r "${desktopName}.app" $out/Applications
> +    runHook postInstall

Please add `preInstall` hook too.
