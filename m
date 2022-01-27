From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mathcomp: 1.13.0 -> 1.14.0
Date: Thu, 27 Jan 2022 23:45:00 +0000
Message-ID: <157033.rc794092198@nixpkgs.nixlore.dev>
In-Reply-To: <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
References: <157033@nixpkgs.nixlore.dev> <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157033#discussion_r794092198
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
> @@ -6,11 +6,12 @@ mkCoqDerivation rec {
>    domain = "gitlab.inria.fr";
>    inherit version;
>    defaultVersion = with lib.versions; lib.switch coq.coq-version [
> -    { case = range "8.8" "8.14"; out = "4.3.0"; }
> +    { case = range "8.8" "8.15"; out = "4.4.0"; }

Maybe we can leave out the upper bound, like in the opam package (CC @silene)
