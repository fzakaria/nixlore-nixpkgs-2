From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.0.0 -> 1.1.0
Date: Fri, 16 Jul 2021 14:27:10 +0000
Message-ID: <130023.rc671298214@nixpkgs.nixlore.dev>
In-Reply-To: <130023.rc671294206@nixpkgs.nixlore.dev>
References: <130023@nixpkgs.nixlore.dev> <130023.rc671294206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130023#discussion_r671298214
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -5,22 +5,26 @@ with lib; mkCoqDerivation {
> [...]
>    release."1.0.0".sha256  = "0yykygs0z6fby6vkiaiv3azy1i9yx4rqg8xdlgkwnf2284hffzpp";
>    release."0.10.0".sha256 = "1a3vry9nzavrlrdlq3cys3f8kpq3bz447q8c4c7lh2qal61wb32h";
>    releaseRev = v: "v${v}";
>  
>    nativeBuildInputs = [ which ];
>  
> -  propagatedBuildInputs = [ coq-elpi ];
> +  propagatedBuildInputs = [ coq-elpi coq.ocaml ];

You are right, I do not think it does need to.
