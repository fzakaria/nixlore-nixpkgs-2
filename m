From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: fix wrong manifest hash; add superherointj as maintainer
Date: Tue, 24 Aug 2021 20:23:06 +0000
Message-ID: <135585.rc695175669@nixpkgs.nixlore.dev>
In-Reply-To: <135585.rc695154076@nixpkgs.nixlore.dev>
References: <135585@nixpkgs.nixlore.dev> <135585.rc695154076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135585#discussion_r695175669
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -55,7 +55,10 @@ buildGoModule rec {
> [...]
>      homepage = "https://fluxcd.io";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ jlesquembre ];
> +    maintainers = with maintainers; [
> +      jlesquembre
> +      superherointj
> +    ];
>      platforms = platforms.unix;

Done
