From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqeal: master, add dependency
Date: Tue, 26 Oct 2021 09:39:38 +0000
Message-ID: <142858.rc736345191@nixpkgs.nixlore.dev>
In-Reply-To: <142858.rc736338169@nixpkgs.nixlore.dev>
References: <142858@nixpkgs.nixlore.dev> <142858.rc736338169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142858#discussion_r736345191
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
> @@ -19,7 +20,8 @@ with lib; mkCoqDerivation {
>    release."1.0.3".sha256 = "0hc63ny7phzbihy8l7wxjvn3haxx8jfnhi91iw8hkq8n29i23v24";
>  
>    extraBuildInputs = [ which ];
> -  propagatedBuildInputs = [ mathcomp.algebra bignums paramcoq multinomials ];
> +  propagatedBuildInputs =
> +    [ mathcomp.algebra bignums paramcoq multinomials mathcomp-real-closed ];

@SuperSandro2000 I'm very much in favor of using an auto-formatter, but could you make sure that this recommendation is documented in the contributing guidelines? For now, there is nothing on Nix formatting in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md nor in https://nixos.org/manual/nixpkgs/unstable/#idm140737315817472.
