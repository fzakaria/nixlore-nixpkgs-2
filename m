From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlprop: init at 2022-08-18
Date: Tue, 29 Nov 2022 20:42:07 +0000
Message-ID: <202931.rc1035265210@nixpkgs.nixlore.dev>
In-Reply-To: <202931.patch.9454b54ed235@nixpkgs.nixlore.dev>
References: <202931@nixpkgs.nixlore.dev> <202931.patch.9454b54ed235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202931#discussion_r1035265210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlprop/default.nix b/pkgs/tools/wayland/wlprop/default.nix
> @@ -0,0 +1,36 @@
> +{ fetchgit, gawk, jq, lib, makeWrapper, slurp, stdenv, sway }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wlprop";
> +  version = "2022-08-18";

```suggestion
  version = "unstable-2022-08-18";
```
