From: "wunderbrick" <wunderbrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Mon, 22 Mar 2021 00:03:53 +0000
Message-ID: <116576.rc598360880@nixpkgs.nixlore.dev>
In-Reply-To: <116576.rc597298836@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev> <116576.rc597298836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#discussion_r598360880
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

Each of the commits was intentional so I don't know what you mean by accident. Thanks for the review. I will do whatever I need to do once I understand.
