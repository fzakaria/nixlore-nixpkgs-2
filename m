From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Tue, 09 Mar 2021 23:49:06 +0000
Message-ID: <115474.rc590836053@nixpkgs.nixlore.dev>
In-Reply-To: <115474.rc590050056@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev> <115474.rc590050056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#discussion_r590836053
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/bgpalerter/default.nix b/pkgs/servers/monitoring/bgpalerter/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  inherit src version;
> +
> +  nativeBuildInputs = [ makeWrapper nodejs ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ln -s ${buildEnv}/lib/node_modules node_modules

Ok, that's done. I've added the new packages in a separate commit as the regenerated file affects other packages as well.
