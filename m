From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: add updateScript
Date: Tue, 21 Sep 2021 04:14:13 +0000
Message-ID: <138776.rc712682027@nixpkgs.nixlore.dev>
In-Reply-To: <138776.rc712681361@nixpkgs.nixlore.dev>
References: <138776@nixpkgs.nixlore.dev> <138776.rc712681361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138776#discussion_r712682027
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -50,6 +51,8 @@ buildGoModule rec {
>      done
>    '';
>  
> +  passthru.updateScript = ./update.sh;

Doesn't handle the extra manifest. Or does it?
