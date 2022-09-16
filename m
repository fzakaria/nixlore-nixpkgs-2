From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-sphinxemoji: init at 0.2.0
Date: Fri, 16 Sep 2022 13:30:47 +0000
Message-ID: <145443.rc973027546@nixpkgs.nixlore.dev>
In-Reply-To: <145443.rc972879155@nixpkgs.nixlore.dev>
References: <145443@nixpkgs.nixlore.dev> <145443.rc972879155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145443#discussion_r973027546
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxemoji/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/share/doc/python/$pname
> +    cp -r ./docs/build/html $out/share/doc/python/$pname
> +  '';
> +
> +  pythonImportsCheck = [ "sphinxemoji" ];
> +
> +  meta = with lib; {
> +    description = "extension to use emoji codes in your Sphinx documentation";

Okay.
