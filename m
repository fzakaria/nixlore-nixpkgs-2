From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Fri, 23 Apr 2021 03:44:32 +0000
Message-ID: <120224.rc618918431@nixpkgs.nixlore.dev>
In-Reply-To: <120224.rc618786468@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.rc618786468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r618918431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -46,6 +45,10 @@ buildGoPackage rec {
>  
>    buildTargets = [ "full" ];
>  
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

Yeah, it enabled a default checkPhase but thats good.
