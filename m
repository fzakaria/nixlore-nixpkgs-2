From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Tue, 11 Jul 2023 12:01:52 +0000
Message-ID: <236650.rc1259633640@nixpkgs.nixlore.dev>
In-Reply-To: <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.patch.808230e172a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1259633640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fs2-knossos/default.nix b/pkgs/games/fs2-knossos/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  yarnDeps = mkYarnModules {
> +    pname = "${pname}-yarn-deps";
> +    inherit version;
> +    packageJSON = ./package.json;
> +    yarnLock = ./yarn.lock;
> +    yarnNix = ./yarn.nix;
> +  };

Can we use the newer yarn/npm tooling that does not reequire commited nix and lock files?
