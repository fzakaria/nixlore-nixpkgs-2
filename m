From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mauiki index-fm 2.1.1 segfault when trying to start
Date: Sat, 23 Apr 2022 16:39:19 +0000
Message-ID: <169936.c1107531678@nixpkgs.nixlore.dev>
In-Reply-To: <169936@nixpkgs.nixlore.dev>
References: <169936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169936#issuecomment-1107531678
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading QT dependencies from 5.15 to 5.14 seems to solve the problem. I'm able to launch index-fm 2.1.1 (including mauikit dependencies @ 2.1.1). Maybe this is a upstream problem?
