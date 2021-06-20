From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Sun, 20 Jun 2021 14:31:05 +0000
Message-ID: <121937.rc654944167@nixpkgs.nixlore.dev>
In-Reply-To: <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r654944167
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    bash ./sample_head.sh -v --file README.md
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mv optparse.bash $out/bin/

./results/optparse-bash/bin/optparse.bash 
bash: ./results/optparse-bash/bin/optparse.bash: Permission denied

You can use '[install](https://www.geeksforgeeks.org/install-command-in-linux-with-examples/)' command to set permission.
