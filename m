From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_15.libcxxabi: fix build on Linux and Darwin
Date: Sat, 26 Aug 2023 11:46:40 +0000
Message-ID: <251566.c1694311933@nixpkgs.nixlore.dev>
In-Reply-To: <251566@nixpkgs.nixlore.dev>
References: <251566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251566#issuecomment-1694311933
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, damn. Yeah. That was the fix I should have made in #251255 I ended up accidentally setting `-nostdlib` on Linux outside of `useLLVM`, which obviously wasn’t right. I can confirm Darwin still builds after this PR.
