From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Fri, 25 Dec 2020 00:01:49 +0000
Message-ID: <93711.rc548765557@nixpkgs.nixlore.dev>
In-Reply-To: <93711.rc547980335@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.rc547980335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r548765557
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-cli/default.nix b/pkgs/tools/security/step-cli/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +buildGoModule rec {
>    pname = "step-cli";
> -  version = "0.13.3";
> -
> -  goPackagePath = "github.com/smallstep/cli";
> +  version = "0.15.3-22-g3ddc5aa";
>  
> +  # 0.15.3 isn't enough, because we need https://github.com/smallstep/cli/pull/394

Unfortunately, no. It doesn't apply cleanly.
