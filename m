From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.1.1 -> 2.1.2
Date: Tue, 14 Sep 2021 08:00:46 +0000
Message-ID: <137719.rc708014299@nixpkgs.nixlore.dev>
In-Reply-To: <137719.patch.5fc03c119c0b@nixpkgs.nixlore.dev>
References: <137719@nixpkgs.nixlore.dev> <137719.patch.5fc03c119c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137719#discussion_r708014299
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,18 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.1.1";
> +  version = "2.1.2";
>    commit = "57abbf95ed160c88b2634ec4d37df9555cc74fb3";

`commit` should be updated to: "7af9dfb3524c13e941ab604e36e49a617fe47d2e"
As this is a PR by a bot. How should this be done?
