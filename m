From: "kwbauson" <kwbauson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Tue, 14 Feb 2023 01:10:51 +0000
Message-ID: <210576.rc1105186079@nixpkgs.nixlore.dev>
In-Reply-To: <210576.rc1103709548@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev> <210576.rc1103709548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#discussion_r1105186079
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -74,6 +74,16 @@ with lib;
>      default = null;
>    });
>  
> +  rawNameSuffix = mkOption {

I ended up just using `name` and removing the `escapeShellArg`, so removed this option
