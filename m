From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: init at 3.4.1
Date: Sun, 05 Feb 2023 08:01:41 +0000
Message-ID: <214699.rc1096639913@nixpkgs.nixlore.dev>
In-Reply-To: <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
References: <214699@nixpkgs.nixlore.dev> <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214699#discussion_r1096639913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 755 "$src/packages/yarnpkg-cli/bin/yarn.js" "$out/bin/yarn"

Can we build this file manually?
