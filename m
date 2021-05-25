From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update step certificates and cli
Date: Tue, 25 May 2021 11:05:33 +0000
Message-ID: <124347.rc638685985@nixpkgs.nixlore.dev>
In-Reply-To: <124347.patch.1270b7977172@nixpkgs.nixlore.dev>
References: <124347@nixpkgs.nixlore.dev> <124347.patch.1270b7977172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124347#discussion_r638685985
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-cli/default.nix b/pkgs/tools/security/step-cli/default.nix
> @@ -6,21 +6,21 @@
>  
>  buildGoModule rec {
>    pname = "step-cli";
> -  version = "0.15.3-22-g3ddc5aa";
> +  version = "0.15.16";
>  
>    # 0.15.3 isn't enough, because we need https://github.com/smallstep/cli/pull/394

This comment could be removed.
