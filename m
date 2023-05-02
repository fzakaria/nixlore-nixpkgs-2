From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 18:23:54 +0000
Message-ID: <229433.rc1182898883@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182364140@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182364140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182898883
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

I get that. I also get the point of being a different `src` and it makes sense.

What I'm not getting is that if the PR is squashed together and then merged in as a single commit, which is what I understood from your earlier comment, the separate commits disappear and it doesn't affect bisecting whatsoever.

If the PR is merged as separate commits, then there's a commit in the git history that results in a package that doesn't build correctly or builds but the executable is misbehaving. That's what I'd liked to avoid as I don't see how it could be beneficial for anyone doing bisecting ending up in a commit that we know is broken.

Am I missing something?
