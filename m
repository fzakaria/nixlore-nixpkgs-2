From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Mon, 30 May 2022 16:34:25 +0000
Message-ID: <175379.rc884978878@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc884958476@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc884958476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r884978878
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    $out/share/icons/hicolor/512x512/apps/frame.png
> +    substituteInPlace $out/share/applications/frame.desktop \
> +    --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    mainProgram = "framesh";
> +    description = "A native web3 interface, that lets you interact with dapps";

removed comma
