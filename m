From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 13 -> 14
Date: Sat, 04 Jun 2022 13:59:53 +0000
Message-ID: <165701.c1146617866@nixpkgs.nixlore.dev>
In-Reply-To: <165701@nixpkgs.nixlore.dev>
References: <165701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165701#issuecomment-1146617866
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be ready now, at least I've seen lots of fixes for LLVM 14 in the meantime, so I expect only very few breakages.
When excluding `mesa`, this might not trigger that many rebuilds so it might even be possible to use `nixpkgs-review` for testing this. However, I currently don't have a powerful enough builder anymore so I cannot verify it that way.
I'm not sure what's the best way to move this forward... :o
