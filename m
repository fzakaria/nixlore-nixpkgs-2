From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 12:48:25 +0000
Message-ID: <229433.rc1182501411@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182364140@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182501411
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix b/pkgs/development/interpreters/bqn/cbqn/cbqn-bytecode.nix
> @@ -5,13 +5,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "cbqn-bytecode";
> -  version = "unstable-2023-01-27";
> +  version = "unstable-2023-04-19";

Split the changes up in different commits. I don't see what the benefit is here if it is being built as a single commit and merged in as a single commit, but I guess it's a matter of following practices of the repository, so I'll comply.
