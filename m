From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Tue, 01 Apr 2025 06:34:32 +0000
Message-ID: <121293.c2768317429@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-2768317429
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given [#121427 (comment)](https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-831141768), do I understand correctly that all the PRs titled `prefer 'install' over *` actually did nothing to fix the leaks or even reintroduced it?

If so, fixing `install(1)` to be atomic would be the best way forward, right?
