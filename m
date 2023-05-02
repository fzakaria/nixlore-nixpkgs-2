From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 11:24:15 +0000
Message-ID: <229433.rc1182419420@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182364140@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182419420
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

As @sternenseemann said, `cbqn-bytecode` should match the submodule used by `CBQN`. If done in two commits, the first commit will result in a version that either doesn't build correctly or doesn't work correctly.
