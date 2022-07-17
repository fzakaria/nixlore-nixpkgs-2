From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Sun, 17 Jul 2022 10:23:00 +0000
Message-ID: <157874.c1186471422@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1186471422
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libproxy could now be moved of 78 but cjs remains a problem as well as some other dependents.
So the refactor in https://github.com/NixOS/nixpkgs/pull/179822 still includes 78.
