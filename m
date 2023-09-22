From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 12:28:08 +0000
Message-ID: <256099.c1731332206@nixpkgs.nixlore.dev>
In-Reply-To: <256099@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#issuecomment-1731332206
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has totally broken linux_testing.  RCs don't have tarballs on kernel.org.  You have to fetch them from cgit (which also means they have to use `fetchzip`, because cgit tarballs are not stable).
