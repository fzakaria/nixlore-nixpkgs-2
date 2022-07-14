From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 14 Jul 2022 18:14:21 +0000
Message-ID: <175379.rc921445014@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc921378169@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc921378169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r921445014
X-GitHub-Login: SuperSandro2000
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

> According to [nixos manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description), this should be a one line description.

It is one line. GitHub just wraps it around.



> So how about: "Native web3 interface that lets you interact with dapps via web3 protocols like ethereum" and keep the long description

The long one is a bit short for a long description and does not contain to many additional information. Usually long descriptions go over ~5 or more lines.
