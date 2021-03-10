From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.multinomials: 1.5.2 -> 1.5.4
Date: Wed, 10 Mar 2021 13:30:36 +0000
Message-ID: <115427.rc591507378@nixpkgs.nixlore.dev>
In-Reply-To: <115427.rc591442071@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev> <115427.rc591442071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427#discussion_r591507378
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -1,18 +1,22 @@
> [...]
>  
>    namePrefix = [ "coq" "mathcomp" ];
>    pname = "multinomials";
>    owner = "math-comp";
>    inherit version;
>    defaultVersion =  with versions; switch [ coq.version mathcomp.version ] [
> +      { cases = [ (range "8.10" "8.13") "1.12.0" ];             out = "1.5.4"; }
> +      { cases = [ (range "8.10" "8.12") "1.12.0" ];             out = "1.5.3"; }

Alright. That may be seen as a comment written in nix syntax. Let’s merge then.
