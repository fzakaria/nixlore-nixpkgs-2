From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Thu, 28 Apr 2022 23:48:36 +0000
Message-ID: <170566.rc861385952@nixpkgs.nixlore.dev>
In-Reply-To: <170566.rc861363986@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev> <170566.rc861363986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#discussion_r861385952
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  ldflags = [
> +    "-s" "-w" "-X main.Version=v${version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''

https://github.com/NixOS/nixpkgs/pull/170566/commits/73eb3b9f2d8e4961a2f35b1cf257051370a86667
