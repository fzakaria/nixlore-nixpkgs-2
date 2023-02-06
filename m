From: "ryota-ka" <ryota-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: init at 3.4.1
Date: Mon, 06 Feb 2023 03:58:53 +0000
Message-ID: <214699.rc1096923208@nixpkgs.nixlore.dev>
In-Reply-To: <214699.rc1096639913@nixpkgs.nixlore.dev>
References: <214699@nixpkgs.nixlore.dev> <214699.rc1096639913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214699#discussion_r1096923208
X-GitHub-Login: ryota-ka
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

Okay, I'll try it.
