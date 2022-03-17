From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable python when cross-compiling
Date: Thu, 17 Mar 2022 18:33:24 +0000
Message-ID: <164622.c1071195831@nixpkgs.nixlore.dev>
In-Reply-To: <164622@nixpkgs.nixlore.dev>
References: <164622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164622#issuecomment-1071195831
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/linux-audit/audit-userspace/blob/v2.8.5/configure.ac#L102) is the problematic bit in the configure script. As a side note, we should probably use `--with-python3` in the future instead as well, but it also suffers from the same flaw, so it doesn't really matter.
