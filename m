From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.21.3.4021-5a0a3e4b2 -> 1.21.3.4046-3c1c83ba4
Date: Wed, 17 Feb 2021 18:58:57 +0000
Message-ID: <113480.c780777033@nixpkgs.nixlore.dev>
In-Reply-To: <113480@nixpkgs.nixlore.dev>
References: <113480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113480#issuecomment-780777033
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 113480` at [ea33f24](https://github.com/NixOS/nixpkgs/commit/ea33f246d36a73c04f209c45fcc7c6cf6e0dc954) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> 1 suggestion:
> Result of `nixpkgs-review pr 113480` at [ea33f24](https://github.com/NixOS/nixpkgs/commit/ea33f246d36a73c04f209c45fcc7c6cf6e0dc954) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:
> 1 suggestion:

Is this something I can / should do something about?
I don't feel myself too comfortable just changing something.

According to https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md, it would be as simple as adding ```runHook preInstall``` & ```runHook postInstall``` to the installPhase block.
In case this would be necessary, I can add this to my PR.
