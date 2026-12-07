From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackgages `qiskit` collision
Date: Mon, 07 Dec 2026 22:15:18 +0000
Message-ID: <109622.c7497830393@nixpkgs.nixlore.dev>
In-Reply-To: <109622@nixpkgs.nixlore.dev>
References: <109622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109622#issuecomment-7497830393
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master, `python3.withPackages (ps: [ ps.qiskit ])` builds without any file collision and `import qiskit` works (qiskit 2.6.2).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
