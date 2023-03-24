From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Fri, 24 Mar 2023 11:30:28 +0000
Message-ID: <222220.c1482656910@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1482656910
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius did you mean to squash the commits you pushed? (If so, I think it's still worth noting in the commit message that this includes fixes from 00839fea22bfa118b3897519d3a3be0f447dbeb1, 0ee52512f0fd4f5b675ba9f742a300b50adf27d3, and abba4c313bcf515aceac1c9d96c61bd78b70f090)

Also the `aarch64-linux` FileCheck fail ofborg was seeing (our motivation for bumping `llvmPackages_git` to 15 before continuing to work on it) seems to have disappeared; pretty spooky 👀.
