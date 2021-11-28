From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sun, 28 Nov 2021 20:53:45 +0000
Message-ID: <147625.c981150244@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-981150244
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about PRs with only deleted file(s)? The `if: env.PR_DIFF` conditions that have been removed were a guard to cover that case.

Should be fixed by `--no-run-if-empty`
