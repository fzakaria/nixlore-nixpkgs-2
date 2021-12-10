From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ben-nanonote: drop
Date: Fri, 10 Dec 2021 01:18:04 +0000
Message-ID: <149914.c990483484@nixpkgs.nixlore.dev>
In-Reply-To: <149914@nixpkgs.nixlore.dev>
References: <149914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149914#issuecomment-990483484
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various issues with uclibc, apparently. Hopefully https://github.com/NixOS/nixpkgs/pull/149953 will get it back in working order.

I haven't been paying close attention to eval failures on release-cross, I should take a look at these. I definitely agree with removing vaporware jobs but I bet a lot of these are easy to fix :)
