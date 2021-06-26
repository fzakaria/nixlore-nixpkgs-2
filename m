From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 0.99.8.1 -> 0.99.10.1
Date: Sat, 26 Jun 2021 17:06:51 +0000
Message-ID: <128159.rc659193241@nixpkgs.nixlore.dev>
In-Reply-To: <128159.patch.193e721cb2dc@nixpkgs.nixlore.dev>
References: <128159@nixpkgs.nixlore.dev> <128159.patch.193e721cb2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128159#discussion_r659193241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -6,23 +6,15 @@
> [...]
>      rev = version;
> -    sha256 = "0h3slgpj6zdc0rwmyr9zb0vgf53283hpwb7h26skdswmggsk90i5";
> +    sha256 = "sha256-gqV+pJNaU+GnYiUo/imofgNdeM+AtDg/pSH7aoqhkYA=";
>    };
>  
> -  patches = [
> -    # Backport fix for broken build on glib-2.68
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
