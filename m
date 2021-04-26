From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Mon, 26 Apr 2021 16:41:19 +0000
Message-ID: <120733.c826986826@nixpkgs.nixlore.dev>
In-Reply-To: <120733@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#issuecomment-826986826
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package built successfully:
> 1 suggestion:
> 
>     * warning: [missing-phase-hooks](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md?rgh-link-date=2021-04-26T12%3A41%3A26Z)
>       `installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.
>       Near pkgs/shells/zsh/zsh-z/default.nix:16:3:
>       ```
>          |
>       16 |   installPhase = ''
>          |   ^
>       ```

I'm unsure if this is relevant or not, I guess so? though the other zsh packages in this directory don't contain these lines.
