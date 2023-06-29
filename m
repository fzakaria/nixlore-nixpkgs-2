From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Thu, 29 Jun 2023 22:18:48 +0000
Message-ID: <213453.c1613872669@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1613872669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please try this PR?  It should fix the problem.

https://github.com/NixOS/nixpkgs/pull/238154
