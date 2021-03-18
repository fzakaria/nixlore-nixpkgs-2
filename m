From: "wunderbrick" <wunderbrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Thu, 18 Mar 2021 23:45:31 +0000
Message-ID: <116576.rc597314656@nixpkgs.nixlore.dev>
In-Reply-To: <116576.rc597298836@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev> <116576.rc597298836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#discussion_r597314656
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapper ${mono}/bin/mono $out/bin/juniper \
> +      --add-flags "$out/Juniper.exe \$@"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Functional reactive programming language for programming Arduino";

I'm not sure which commits you're referring to. Sorry, this is my first time doing this.
