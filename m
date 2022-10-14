From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cduce: init at 0.7.0-rc11
Date: Fri, 14 Oct 2022 23:15:09 +0000
Message-ID: <196049.rc996210415@nixpkgs.nixlore.dev>
In-Reply-To: <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev> <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049#discussion_r996210415
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cduce/common.nix b/pkgs/development/ocaml-modules/cduce/common.nix
> @@ -0,0 +1,14 @@
> +{ lib }:
> +
> +{
> +  version = "0.7.0-rc11";
> +  useDune2 = true;
> +  src = builtins.fetchGit {
> +    url = "https://gitlab.math.univ-paris-diderot.fr/cduce/cduce.git";
> +    rev = "bcbb652879090fe0a0531491d8048296a343cbcf";

I choosed this commit because it is when they bumped the rc number we could go unstable with latest master and we compile up to 4.13. I let the requester to choose.
```suggestion
    rev = "3cba0c56c55a553bc2e4d1f23baf14096d156d0c";
```
