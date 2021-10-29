From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.5.122 -> 1.6.0
Date: Fri, 29 Oct 2021 13:44:11 +0000
Message-ID: <143647.rc739246285@nixpkgs.nixlore.dev>
In-Reply-To: <143647.rc739237270@nixpkgs.nixlore.dev>
References: <143647@nixpkgs.nixlore.dev> <143647.rc739237270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143647#discussion_r739246285
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
> @@ -10,8 +10,8 @@
>  
>  let
>    sha256 = {
> -    "x86_64-linux" = "sha256-Tasynkzyy8UIalQn6qhIuPWDflf4pL76D2czgEijrPw=";
> -    "i686-linux" = "0z6y45sz086njpywg7f0jn6n02qynb1qbi889g2kcgwbfjvmcpm1";
> +    "x86_64-linux" = "sha256-n8i4ZqjugeUfXpTzVgIwVomfPk6HvPEbTZLe/jFgwFg=";
> +    "i686-linux" = "sha256-lLGfhW6el2ZOcaykH1kTjGldXo7/0q5O8QnslnDlWAQ=";
>    }."${stdenv.system}";

Is it a problem? `nix eval github:nixos/nixpkgs/pull/143647/head#legacyPackages.aarch64-darwin.etcher --raw` throws `unsupported on 'aarch64-darwin'` before `attribute 'aarch64-darwin' missing`
