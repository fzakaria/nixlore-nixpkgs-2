From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxpy: 1.1.10 -> 1.1.11
Date: Fri, 05 Mar 2021 23:26:10 +0000
Message-ID: <115210.c791786275@nixpkgs.nixlore.dev>
In-Reply-To: <115210@nixpkgs.nixlore.dev>
References: <115210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115210#issuecomment-791786275
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > **EDIT: downstream `python3Packages.qiskit-ibmq-provider` is broken with this PR, should be fixed in #115211 (tested locally w/ both PRs, works)**.
> 
> next time just combine the PRs.

I didn't know it was broken until I ran the full ``nix-review`` on this PR. There's no real reason it should be, the failing test was some web-related test, which shouldn't relate to an optimization package like ``cvxpy``.
