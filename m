From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-nag: init at 0.8.9
Date: Tue, 22 Mar 2022 12:48:09 +0000
Message-ID: <164816.rc832133761@nixpkgs.nixlore.dev>
In-Reply-To: <164816.rc831723706@nixpkgs.nixlore.dev>
References: <164816@nixpkgs.nixlore.dev> <164816.rc831723706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164816#discussion_r832133761
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cfn-nag/default.nix b/pkgs/development/tools/cfn-nag/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, bundlerEnv, bundlerUpdateScript, ruby }:
> +
> +bundlerEnv {
> +  name = "cfn-nag-0.8.9";

Done
