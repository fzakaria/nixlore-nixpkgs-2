From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaml-cpp*: Refactor, rename, adopt
Date: Tue, 31 Jan 2023 14:33:12 +0000
Message-ID: <213490.rc1092019524@nixpkgs.nixlore.dev>
In-Reply-To: <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
References: <213490@nixpkgs.nixlore.dev> <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213490#discussion_r1092019524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "yaml-cpp-";
> +  };
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

same
