From: "htngr" <htngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefem: init at unstable-2023-02-27
Date: Mon, 27 Feb 2023 12:17:05 +0000
Message-ID: <214155.rc1118661478@nixpkgs.nixlore.dev>
In-Reply-To: <214155.rc1095365633@nixpkgs.nixlore.dev>
References: <214155@nixpkgs.nixlore.dev> <214155.rc1095365633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214155#discussion_r1118661478
X-GitHub-Login: htngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/freefem/default.nix b/pkgs/applications/science/physics/freefem/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  outputs = [ "out" ];
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [ "--enable-optim" ];
> +
> +  # Currently this fails with 1 test
> +  # doCheck = true;

Fixed in current version
