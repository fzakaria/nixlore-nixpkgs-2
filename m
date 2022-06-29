From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 08:06:28 +0000
Message-ID: <179467.rc909325828@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc909308642@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc909308642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909325828
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-ZztaJM87O7T8dl4NMQqVHBqJPdSf18hrh4tYJissVkM=";
> +  };
> +
> +  subPackages = [ "cmd/fastly" ];
> +
> +  vendorSha256 = "sha256-5MvJS10f7YLvO+wCmUJleU27hCJbsNrOIfUZnniGw+E=";
> +  doCheck = true;

Oops, I for some reason misread `true` as `false` :). My bad. You probably should remove that line though because checking is enabled by default.
