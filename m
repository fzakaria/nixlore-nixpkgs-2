From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ent-go: init 0.10.0
Date: Fri, 04 Feb 2022 22:23:20 +0000
Message-ID: <157728.rc799853635@nixpkgs.nixlore.dev>
In-Reply-To: <157728.rc798961541@nixpkgs.nixlore.dev>
References: <157728@nixpkgs.nixlore.dev> <157728.rc798961541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157728#discussion_r799853635
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ent/default.nix b/pkgs/development/tools/ent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = true;
> +

Done
