From: "koralowiec" <koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-neat: init at 2.0.3
Date: Tue, 03 Oct 2023 14:54:22 +0000
Message-ID: <258395.rc1344255505@nixpkgs.nixlore.dev>
In-Reply-To: <258395.rc1343067261@nixpkgs.nixlore.dev>
References: <258395@nixpkgs.nixlore.dev> <258395.rc1343067261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258395#discussion_r1344255505
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-neat/default.nix b/pkgs/applications/networking/cluster/kubectl-neat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-j8v0zJDBqHzmLamIZPW9UvMe9bv/m3JUQKY+wsgMTFk=";
> +  };
> +
> +  vendorHash = "sha256-vGXoYR0DT9V1BD/FN/4szOal0clsLlqReTFkAd2beMw=";
> +
> +  nativeBuildInputs = [
> +    pkgs.bash
> +  ];

But I've just pushed the code without it - I checked that it's not required (I was able to build the package), but to be honest I'm not sure why
