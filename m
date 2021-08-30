From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: fix useDune2
Date: Mon, 30 Aug 2021 10:37:38 +0000
Message-ID: <134362.rc698379405@nixpkgs.nixlore.dev>
In-Reply-To: <134362.patch.90654cce7d17@nixpkgs.nixlore.dev>
References: <134362@nixpkgs.nixlore.dev> <134362.patch.90654cce7d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134362#discussion_r698379405
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -4,7 +4,10 @@ with lib; mkCoqDerivation {
>  
>    namePrefix = [ "coq" "mathcomp" ];
>    pname = "multinomials";
> +  opam-name = "coq-mathcomp-multinomials";

@Zimmi48 could you maybe use the `namePrefix` list to generated a default the `opam-name` automagically? (which would be valid in this case, and I expect many cases actually)
