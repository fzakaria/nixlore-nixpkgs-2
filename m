From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Mon, 07 Dec 2026 22:16:56 +0000
Message-ID: <96083.c7497870390@nixpkgs.nixlore.dev>
In-Reply-To: <96083@nixpkgs.nixlore.dev>
References: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083#issuecomment-7497870390
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by the Kubernetes 1.19.1 update in PR #96446. Clusters set up with easyCerts before that had to reissue their certificates.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
