From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix build on aarch64-darwin
Date: Mon, 16 Aug 2021 20:24:13 +0000
Message-ID: <133579.c899795559@nixpkgs.nixlore.dev>
In-Reply-To: <133579@nixpkgs.nixlore.dev>
References: <133579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133579#issuecomment-899795559
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think ofBorg supports rebase… 

I would recommend maybe rebasing the PR on `git merge-base` of `master` and `staging`, this should reduce the risk of mentioning everyone. Also, retarget and immediately close, and check it worked (and maybe push a staging-rebased version) before reopening.
