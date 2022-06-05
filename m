From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvehound: 1.0.9 -> 1.1.0
Date: Sun, 05 Jun 2022 10:14:49 +0000
Message-ID: <176322.rc889675358@nixpkgs.nixlore.dev>
In-Reply-To: <176322.patch.e9af7d155129@nixpkgs.nixlore.dev>
References: <176322@nixpkgs.nixlore.dev> <176322.patch.e9af7d155129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176322#discussion_r889675358
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cvehound/default.nix b/pkgs/development/tools/analysis/cvehound/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "evdenis";
>      repo = "cvehound";
> -    rev = version;
> -    hash = "sha256-qwQfpelY1Air3wVQ3RziM/+MNOR3jiKmLpO2w6kXZwM=";
> +    rev = "refs/tags/${version}";

Is there a reason behind this change? It's technically correct but unnecessary.
