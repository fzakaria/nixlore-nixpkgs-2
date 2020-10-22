From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peaclock: init at 0.4.3
Date: Thu, 22 Oct 2020 02:39:50 +0000
Message-ID: <101231.r514317309@nixpkgs.nixlore.dev>
In-Reply-To: <101231@nixpkgs.nixlore.dev>
References: <101231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101231#pullrequestreview-514317309
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

hehe it is cute!

I was able to run on macos with these changes, and the LC_ALL=C workaround from https://github.com/octobanana/peaclock/issues/16. It looks like gccStdenv is gcc 9, which has a fully functioning stdc++fs. Although clang 7 is supposed to work, so maybe that would be preferable?
