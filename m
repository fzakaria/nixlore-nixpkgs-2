From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justify: init at unstable-2022-03-19
Date: Thu, 24 Mar 2022 18:06:51 +0000
Message-ID: <165195.rc834590839@nixpkgs.nixlore.dev>
In-Reply-To: <165195.patch.9980495d9c92@nixpkgs.nixlore.dev>
References: <165195@nixpkgs.nixlore.dev> <165195.patch.9980495d9c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165195#discussion_r834590839
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/justify/default.nix b/pkgs/tools/text/justify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  installPhase = ''
> +    install -D justify $out/bin/justify
> +  '';
> +
> +  meta = with lib; {

Looks like I missed this before, could you add `meta.maintainers`? All new packages need to have a maintainer set.
