From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.4 -> 0.3.5
Date: Fri, 15 Apr 2022 23:59:23 +0000
Message-ID: <167819.rc851559621@nixpkgs.nixlore.dev>
In-Reply-To: <167819.rc846450258@nixpkgs.nixlore.dev>
References: <167819@nixpkgs.nixlore.dev> <167819.rc846450258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167819#discussion_r851559621
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -19,16 +19,16 @@ let
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = pname;
> -    rev = "jax-v${version}";
> -    sha256 = "sha256-RZqSJP2vtt8U6nmftV2VzfkMGkkk3100QqsjI7PpQbc=";
> +    rev = "refs/tags/jax-v${version}";

@samuela Yes, there is a good reason: https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
