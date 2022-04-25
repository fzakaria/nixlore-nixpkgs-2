From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: init at 5.18.4
Date: Mon, 25 Apr 2022 12:17:11 +0000
Message-ID: <169625.rc857562352@nixpkgs.nixlore.dev>
In-Reply-To: <169625.rc857389007@nixpkgs.nixlore.dev>
References: <169625@nixpkgs.nixlore.dev> <169625.rc857389007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169625#discussion_r857562352
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/devspace/default.nix b/pkgs/development/tools/misc/devspace/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  doCheck = false;

Okay, I will add a comment and start working on a `nixosTests` in a separated PR
