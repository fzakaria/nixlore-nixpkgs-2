From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: init at 5.18.4
Date: Mon, 25 Apr 2022 08:40:19 +0000
Message-ID: <169625.rc857389007@nixpkgs.nixlore.dev>
In-Reply-To: <169625.patch.a14a51f4172b@nixpkgs.nixlore.dev>
References: <169625@nixpkgs.nixlore.dev> <169625.patch.a14a51f4172b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169625#discussion_r857389007
X-GitHub-Login: gador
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

Is there a reason we disable the checks here?
