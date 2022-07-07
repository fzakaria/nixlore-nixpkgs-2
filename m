From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Thu, 07 Jul 2022 16:10:03 +0000
Message-ID: <180299.rc916052521@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916052521
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenvNoCC, callPackage, lib }:
> +let
> +  version = "0.1.1";
> +  pname = "bun";
> +  meta = with lib; {
> +    homepage = "https://bun.sh";
> +    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-${version}";
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one.";

```suggestion
    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
```

violation of CONTRIBUTING
