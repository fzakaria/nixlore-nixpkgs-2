From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 17:03:09 +0000
Message-ID: <180724.rc976785715@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r976785715
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix b/pkgs/development/ocaml-modules/happy-eyeballs/mirage.nix
> @@ -1,25 +1,39 @@
> [...]
>      happy-eyeballs
> -    logs
>      lwt
> +    mirage-clock
> +    mirage-random
> +    mirage-time
>      tcpip
>    ];

![image](https://user-images.githubusercontent.com/5861043/191566533-45972f8a-3c60-4ac0-aac0-88c7df493171.png)

mirage-clock, mirage-random, mirage-time is not propagated. Please move it to buildInputs.
