From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.greeclimate: 1.1.0 -> 1.1.1
Date: Sat, 16 Apr 2022 00:27:48 +0000
Message-ID: <167939.rc851563527@nixpkgs.nixlore.dev>
In-Reply-To: <167939.rc846669312@nixpkgs.nixlore.dev>
References: <167939@nixpkgs.nixlore.dev> <167939.rc846669312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167939#discussion_r851563527
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
> @@ -10,16 +10,16 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "cmroche";
>      repo = "greeclimate";
> -    rev = "v${version}";
> -    hash = "sha256-KVrm99aP2Nq15pDa8zaYIvTTcl6JEYU+7IkcMayHRQw=";
> +    rev = "refs/tags/v${version}";

https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8 yes
