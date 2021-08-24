From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: fix wrong manifest hash; add superherointj as maintainer
Date: Tue, 24 Aug 2021 19:49:15 +0000
Message-ID: <135585.rc695154076@nixpkgs.nixlore.dev>
In-Reply-To: <135585.patch.8440a5175474@nixpkgs.nixlore.dev>
References: <135585@nixpkgs.nixlore.dev> <135585.patch.8440a5175474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135585#discussion_r695154076
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
buildGoModule defaults to a subset of unix.
