From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 12:23:56 +0000
Message-ID: <229433.rc1182475955@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182364140@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182475955
X-GitHub-Login: AndersonTorres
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

Albeit being strongly correlated, they are different `src`, therefore each `src` update deserves a dedicated commit.
This is the current practice of Nixpkgs commits, helping the track of each `src` changes.
(Obviously, it can be done in the same Pull Request.)
