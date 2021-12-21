From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomerium: 0.14.7 -> 0.15.7
Date: Tue, 21 Dec 2021 20:42:03 +0000
Message-ID: <138359.c999080758@nixpkgs.nixlore.dev>
In-Reply-To: <138359@nixpkgs.nixlore.dev>
References: <138359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138359#issuecomment-999080758
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking sources
> @nix { "action": "setPhase", "phase": "patchPhase" }
> patching sources
> @nix { "action": "setPhase", "phase": "configurePhase" }
> configuring
> gn flags:  
> ERROR Can't find source root.
> I could not find a ".gn" file in the current directory or any parent,
> and the --root command-line argument was not specified.
> ```

You're gonna have to be more specific, I think? Your previous comment seemed to indicate you managed to build everything successfully.
