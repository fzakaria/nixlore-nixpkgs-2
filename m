From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some (all?) GTK applications make ~10k openat(...) syscalls for icons on startup
Date: Sat, 24 Jul 2021 03:29:45 +0000
Message-ID: <131159.c885993247@nixpkgs.nixlore.dev>
In-Reply-To: <131159@nixpkgs.nixlore.dev>
References: <131159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131159#issuecomment-885993247
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK applications on my Pinephone take ~6s to load, but even with `XDG_DATA_DIRS=` (which removes the 10k openat(...) calls), it still takes 6s to load, so this issue is not the performance issue.

I will close this issue, and investigate further.
