From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncoid: handle syncing dataset without a parent
Date: Sun, 21 Aug 2022 22:06:03 +0000
Message-ID: <180111.c1221629087@nixpkgs.nixlore.dev>
In-Reply-To: <180111@nixpkgs.nixlore.dev>
References: <180111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180111#issuecomment-1221629087
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this in March in https://github.com/NixOS/nixpkgs/pull/165204, but it was never reviewed by anyone with commit access. My solution is a bit more thorough, as it removes the unnecessary delegation to the source's parent (unnecessary because the source must always exist), which also eliminates the bug.
