From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Fri, 21 Jan 2022 03:00:41 +0000
Message-ID: <148175.rc789314340@nixpkgs.nixlore.dev>
In-Reply-To: <148175.rc789071117@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.rc789071117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r789314340
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/opt/abricotine $out/share/pixmaps
> +    cp -r . $out/opt/abricotine
> +    # Icons dir does not follow typical structure
> +    cp $out/opt/abricotine/icons/abricotine.svg $out/share/pixmaps/
> +    cp ${exec_script} $out/opt/abricotine/exec_script
> +    chmod u+x $out/opt/abricotine/exec_script

Done
