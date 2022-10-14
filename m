From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Fri, 14 Oct 2022 11:02:12 +0000
Message-ID: <195359.c1278854280@nixpkgs.nixlore.dev>
In-Reply-To: <195359@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#issuecomment-1278854280
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why I don't let `root.passthru.tests.test-thisroot` check for unbound variables so far is because `thisroot.sh` itself needs refactoring from the upstream.

Here's the PR I sent to the upstream:
https://github.com/root-project/root/pull/11557
