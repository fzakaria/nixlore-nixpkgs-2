From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 14 Jul 2022 18:17:52 +0000
Message-ID: <175379.rc921447756@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc921378169@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc921378169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r921447756
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      $out/share/icons/hicolor/512x512/apps/frame.png
> +    substituteInPlace $out/share/applications/frame.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    mainProgram = "framesh";
> +    description = "A native web3 interface that lets you interact with dapps";

Perhaps one line in the manual is a bit vague and open to interpretation, but ill go with your suggested changes
