From: "ingon" <ingon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Fri, 25 Oct 2024 22:35:39 +0000
Message-ID: <223151.c2438971770@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2438971770
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fix works but everyone must be clear this affects the whole system. It can have side effects on other applications as well so use it with caution.

I should call out that my flake where I put `LC_ALL="C.UTF-8"` was specific for a project that used `ansible` at the time (activated via `direnv`). I've moved to provisioning my servers via `nix`/`colmena` since, so I'm no longer using `ansible` in any capacity. But it seems like ppl are still bumping into this issue, so maybe we should change how `ansible` gets packaged?
