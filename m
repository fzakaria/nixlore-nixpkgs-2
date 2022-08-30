From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 30 Aug 2022 15:21:45 +0000
Message-ID: <188948.rc958623684@nixpkgs.nixlore.dev>
In-Reply-To: <188948.r1090524289@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.r1090524289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r958623684
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvdwxc/default.nix b/pkgs/development/libraries/libvdwxc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      MPICC=mpicc
> +      MPIFC=mpif90
> +    )
> +  '';
> +
> +  configureScript = "../configure";
> +
> +  src = fetchFromGitLab  {

Nitpick: moveup, put after "version"?
