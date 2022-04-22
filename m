From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: Fix glibc-2.34 malloc build error
Date: Fri, 22 Apr 2022 14:30:48 +0000
Message-ID: <169732.r950180001@nixpkgs.nixlore.dev>
In-Reply-To: <169732@nixpkgs.nixlore.dev>
References: <169732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169732#pullrequestreview-950180001
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing this!

I would like 2 changes:
 - a comment that this patch is upstreamed and to be removed for 5.9
 - I can't point to the exact policy, but use `fetchpatch` to https://github.com/Beep6581/RawTherapee/files/6924307/fix-6324.patch.txt instead of including the whole patch.
