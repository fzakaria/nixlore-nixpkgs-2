From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:42:55 +0000
Message-ID: <207183.rc1058990973@nixpkgs.nixlore.dev>
In-Reply-To: <207183.rc1058972981@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev> <207183.rc1058972981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058990973
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix b/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix
> @@ -0,0 +1,64 @@
> [...]
> +    gnum4
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    libuuid
> +    libxcrypt
> +    cudaPackages.cudatoolkit

see for example [Blender](https://github.com/NixOS/nixpkgs/blob/f03f529febbaab7326e9e9b76babca20c73ea445/pkgs/applications/misc/blender/default.nix#L8)
