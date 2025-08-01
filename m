From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 09:40:32 +0000
Message-ID: <146608.c3143915241@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3143915241
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, nixpkgs doesn't want any automatically installed git hooks, e.g. via shellHook.

We could add manually installed hooks, but I'm unsure how useful that'd be. How would we promote and encourage their use, for example? What role would they play? Are they for running existing CI rules earlier (before push) or for introducing new rules?

I assume the hook's rules would also be enforced separately by CI? If so, what'd be the workflow for someone who wants to run the failing rules locally, without installing any git hooks?

I may sound skeptical, but I do think there **is value** in having pre-commit and/or pre-push hooks. I just think we need to consider rough edges that could add friction for contributors. Especially since the goal of such hooks should be to reduce friction.
