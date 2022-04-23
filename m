From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: unconditionally disable pie
Date: Sat, 23 Apr 2022 12:04:28 +0000
Message-ID: <169212.c1107460491@nixpkgs.nixlore.dev>
In-Reply-To: <169212@nixpkgs.nixlore.dev>
References: <169212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169212#issuecomment-1107460491
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should be only a simplifying cleanup, no functional change.

I think it's a no-op at least for x86_64. I initially suspected problematic "pie" on ia64 target but it ended up being an unrelated error.
