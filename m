From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: remove reliance of tests on git file transport
Date: Tue, 01 Nov 2022 18:05:19 +0000
Message-ID: <199015.c1298911523@nixpkgs.nixlore.dev>
In-Reply-To: <199015@nixpkgs.nixlore.dev>
References: <199015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199015#issuecomment-1298911523
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is just a test failure due to a change in Git's behaviour can we just delete `private/pkg/git/git_test.go` in preCheck?
Then we dont need this patch file. We dont run golangci-lint anyway so dont need that part
