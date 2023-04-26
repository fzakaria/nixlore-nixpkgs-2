From: "bluskript" <bluskript@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-sam-cli: 1.53.0 -> 1.78.0
Date: Wed, 26 Apr 2023 20:37:36 +0000
Message-ID: <224039.rc1178373240@nixpkgs.nixlore.dev>
In-Reply-To: <224039.rc1161419621@nixpkgs.nixlore.dev>
References: <224039@nixpkgs.nixlore.dev> <224039.rc1161419621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224039#discussion_r1178373240
X-GitHub-Login: bluskript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -5,11 +5,11 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "aws-sam-cli";
> -  version = "1.53.0";
> +  version = "1.78.0";

I tested this PR locally, and correctly got version 1.78.0 as a version.
```
nix-shell -p '(import ./default.nix {}).aws-sam-cli'
❯ sam --version
SAM CLI, version 1.78.0
```
