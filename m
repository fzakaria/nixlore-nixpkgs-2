From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Sun, 24 Mar 2024 07:46:29 +0000
Message-ID: <224169.rc1536760075@nixpkgs.nixlore.dev>
In-Reply-To: <224169.rc1163837446@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.rc1163837446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1536760075
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      rm anylogic_extracted.tgz
> +      cd ./anylogic
> +      pwd
> +      printf "directory and ready to run.\n\n"
> +      chmod -R a+wr plugins/com.anylogic.examples_*
> +      cd ..
> +      mkdir -p $out/opt
> +      mv anylogic $out/opt

What do you mean?
