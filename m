From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm-spank-stunnel: init at 0.2.2
Date: Fri, 11 Mar 2022 17:26:58 +0000
Message-ID: <163574.rc824925026@nixpkgs.nixlore.dev>
In-Reply-To: <163574.patch.d68782e06146@nixpkgs.nixlore.dev>
References: <163574@nixpkgs.nixlore.dev> <163574.patch.d68782e06146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163574#discussion_r824925026
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm-spank-stunnel/default.nix b/pkgs/servers/computing/slurm-spank-stunnel/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "stanford-rc";
> +    repo = "slurm-spank-stunnel";
> +    rev = version;
> +    sha256 = "15cpd49ccvzsmmr3gk8svm2nz461rvs4ybczckyf4yla0xzp06gj";
> +  };
> +
> +  buildPhase = ''
> +    gcc -I${slurm.dev}/include -shared -fPIC -o stunnel.so slurm-spank-stunnel.c

maybe add comment

`based on slurm-spank-stunnel.spec`
