From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.1.1 -> 4.0.0
Date: Fri, 07 Apr 2023 21:59:00 +0000
Message-ID: <225098.rc1160989262@nixpkgs.nixlore.dev>
In-Reply-To: <225098.rc1160982724@nixpkgs.nixlore.dev>
References: <225098@nixpkgs.nixlore.dev> <225098.rc1160982724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225098#discussion_r1160989262
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -1,42 +1,69 @@
> [...]
> +, htslib
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  ssshtest = fetchFromGitHub {
> +    owner = "ryanlayer";
> +    repo = "ssshtest";

That's just a bash script used to run tests.
