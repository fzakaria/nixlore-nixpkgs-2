From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Wed, 14 Sep 2022 23:54:33 +0000
Message-ID: <190876.rc971394684@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc970826717@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc970826717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r971394684
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/darwin.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  inherit pname version src meta;
> +
> +  nativeBuildInputs = [
> +    undmg
> +  ];
> +
> +  unpackPhase = "undmg $src";

Done 👍
