From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 16:59:57 +0000
Message-ID: <180724.rc976782630@nixpkgs.nixlore.dev>
In-Reply-To: <180724.rc976781479@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.rc976781479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r976782630
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
> @@ -1,25 +1,39 @@
> [...]
> -    logs
>      lwt
> +    mirage-clock
> +    mirage-random
> +    mirage-time
>      tcpip
>    ];
> +  doCheck = false;

Unless someone plans on reverting that in the future.
Would make sense default to be true (in the future).
@vbgl Is there plans for that?
