From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: 0.9.6 -> 0.9.7
Date: Tue, 09 Feb 2021 22:04:40 +0000
Message-ID: <112548.rc573279809@nixpkgs.nixlore.dev>
In-Reply-To: <112548.patch.3b2773da443a@nixpkgs.nixlore.dev>
References: <112548@nixpkgs.nixlore.dev> <112548.patch.3b2773da443a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112548#discussion_r573279809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/podofo/default.nix b/pkgs/development/libraries/podofo/default.nix
> @@ -3,23 +3,14 @@
> [...]
>      url = "mirror://sourceforge/podofo/${pname}-${version}.tar.gz";
> -    sha256 = "0wj0y4zcmj4q79wrn3vv3xq4bb0vhhxs8yifafwy9f2sjm83c5p9";
> +    sha256 = "1f0yvkx6nf99fp741w2y706d8bs9824x1z2gqm3rdy5fv8bfgwkw";
>    };
>  
> -  patches = [
> -    # https://sourceforge.net/p/podofo/tickets/24/
> -    (fetchpatch {

Please remove fetchpatch from inputs.
