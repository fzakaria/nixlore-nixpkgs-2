From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 15:10:28 +0000
Message-ID: <116690.rc670554199@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670554199
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/autosubst/default.nix b/pkgs/development/coq-modules/autosubst/default.nix
> @@ -1,15 +1,18 @@
> [...]
>    release."1.7".rev    = "v1.7";
>    release."1.7".sha256 = "sha256-qoyteQ5W2Noxf12uACOVeHhPLvgmTzrvEo6Ts+FKTGI=";
>  
> -  inherit version;
>    defaultVersion = with versions; switch coq.coq-version [
> -    { case = isGe "8.10"; out = "1.7"; }
> +    { case = isGe "8.10";       out = "1.7"; }
> +    { case = range "8.5" "8.7"; out = "5b40a32e"; }

This is a commit outside the main repository. Are you sure about this?
