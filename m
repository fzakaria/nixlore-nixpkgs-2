From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Wed, 02 Jun 2021 02:36:11 +0000
Message-ID: <123065.rc643609792@nixpkgs.nixlore.dev>
In-Reply-To: <123065.rc639916960@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev> <123065.rc639916960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#discussion_r643609792
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -326,5 +326,14 @@ let
>          --prefix NODE_PATH : ${self.prettier}/lib/node_modules
>        '';
>      };
> +
> +    wavedrom-cli = super.wavedrom-cli.override {
> +      nativeBuildInputs = [ pkgs.pkg-config self.node-pre-gyp ];
> +      buildInputs = with pkgs; [

perhaps we could leave that to a separate PR
