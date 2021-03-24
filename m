From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Wed, 24 Mar 2021 16:37:33 +0000
Message-ID: <104091.c805978281@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-805978281
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not be in 21.05. x86_64 Linux glibc is nearly entirely building but everything else needs testing. I was planning to work on x86_64 Linux musl so we can stop building this for a few days. What might be useful at this point is to switch Hydra to build on i686 Linux.
