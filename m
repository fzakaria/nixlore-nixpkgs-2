From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use correct meson for cross compilation
Date: Sat, 02 Apr 2022 16:04:45 +0000
Message-ID: <166782.c1086669030@nixpkgs.nixlore.dev>
In-Reply-To: <166782@nixpkgs.nixlore.dev>
References: <166782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166782#issuecomment-1086669030
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please retarget this to master? Cross-compiling a lot of stuff is currently broken because of this and it would be great to get it fixed sooner. I tested that this fixes the meson errors when cross-compiling glib for aarch64 from x86_64.

I believe you'll want to rebase the change on master, force push, then change the PR in GitHub's GUI to avoid problems.
