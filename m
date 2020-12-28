From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add rebase-staging.yml
Date: Mon, 28 Dec 2020 23:13:28 +0000
Message-ID: <107520.c751892380@nixpkgs.nixlore.dev>
In-Reply-To: <107520@nixpkgs.nixlore.dev>
References: <107520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107520#issuecomment-751892380
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work but I've noticed what may be a problem.

The actions that run in pull requests (editorconfig, wait-for-ofborg) seem to be skipped when the PR is pushed to by another action. IIRC this is done intentionally by github.

Actions in staging-next PRs also seem to skipped when the pushes are from the merge-staging sync.
