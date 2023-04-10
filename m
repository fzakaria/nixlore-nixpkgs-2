From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-sam-cli: 1.53.0 -> 1.78.0
Date: Mon, 10 Apr 2023 04:15:00 +0000
Message-ID: <224039.rc1161418198@nixpkgs.nixlore.dev>
In-Reply-To: <224039.patch.4c909a762623@nixpkgs.nixlore.dev>
References: <224039@nixpkgs.nixlore.dev> <224039.patch.4c909a762623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224039#discussion_r1161418198
X-GitHub-Login: waynevanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -19,13 +19,13 @@
> [...]
> +  version = "0.76.1";
>  
>    src = fetchFromGitHub {
>      owner = "aws-cloudformation";
>      repo = "cfn-python-lint";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-CNB5LrXllGxy99NjCrbjkUXUpJ72U3pUnWqrqkOiCG8=";
> +    hash = "sha256-CNB5LrXllGxy99NjCrbjkUXUpJ72U3pUnWqrqkOiCG9=";

The diff here is one character: `9` as second last character.

Will need to confirm this, as this unlikely to be the case.
