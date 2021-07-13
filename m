From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.0.0 -> 1.1.0
Date: Tue, 13 Jul 2021 08:39:12 +0000
Message-ID: <130023.rc668551778@nixpkgs.nixlore.dev>
In-Reply-To: <130023.patch.7ded69f4c413@nixpkgs.nixlore.dev>
References: <130023@nixpkgs.nixlore.dev> <130023.patch.7ded69f4c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130023#discussion_r668551778
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -5,22 +5,25 @@ with lib; mkCoqDerivation {
> [...]
>  
>    meta = {
> -    description = "Coq plugin embedding ELPI.";
> -    maintainers = [ maintainers.cohencyril ];
> -    license = licenses.lgpl21;
> +    description = "High level commands to declare a hierarchy based on packed classes";
> +    maintainers = with maintainers; [ cohencyril siraben ];
> +    license = licenses.mit;

well spotted!
