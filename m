From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-sam-cli: 1.53.0 -> 1.78.0
Date: Mon, 10 Apr 2023 04:19:32 +0000
Message-ID: <224039.rc1161419621@nixpkgs.nixlore.dev>
In-Reply-To: <224039.patch.46d81ea6b632@nixpkgs.nixlore.dev>
References: <224039@nixpkgs.nixlore.dev> <224039.patch.46d81ea6b632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224039#discussion_r1161419621
X-GitHub-Login: waynevanson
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

I've pulled in the 4 commits from this branch into a local branch and running `sam --version` outputted `SAM CLI, version 1.53.0`.

Still investigating to see if that's a fault of this PR or not.
