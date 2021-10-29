From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.5.122 -> 1.6.0
Date: Fri, 29 Oct 2021 14:02:53 +0000
Message-ID: <143647.rc739261918@nixpkgs.nixlore.dev>
In-Reply-To: <143647.rc739237270@nixpkgs.nixlore.dev>
References: <143647@nixpkgs.nixlore.dev> <143647.rc739237270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143647#discussion_r739261918
X-GitHub-Login: SuperSandro2000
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

Yes it is. If you are evalling to list all rebuild package in nixpkgs-review this will abort with an syntax error on other platforms. All packages should at least eval with a throw on every platform.
