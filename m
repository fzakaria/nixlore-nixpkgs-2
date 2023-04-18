From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: unstable-2023-03-18 -> 0.1.2
Date: Tue, 18 Apr 2023 19:31:22 +0000
Message-ID: <226909.rc1170484545@nixpkgs.nixlore.dev>
In-Reply-To: <226909.rc1170475724@nixpkgs.nixlore.dev>
References: <226909@nixpkgs.nixlore.dev> <226909.rc1170475724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226909#discussion_r1170484545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
> @@ -1,18 +1,21 @@
> [...]
> +    hash = "sha256-0wLBFZdFaGTselRZIJ809wHQFhAjt4sdmZp12LQOB9I=";
>    };
>  
> -  vendorSha256 = "sha256-K/d/ip8icc+rjTmajsGxw5aij1VMW6wJJu4LCkKqaVQ=";
> +  vendorHash = "sha256-GBqt5qSM2mDAS7klWdJiC6t5HaVKaP0PjecYnHZBzrc=";
>  
>    ldflags = [
>      "-s"

Applied, thanks!
