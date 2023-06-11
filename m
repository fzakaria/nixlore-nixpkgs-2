From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `b9e05544`
Date: Sun, 11 Jun 2023 15:32:16 +0000
Message-ID: <236552.c1586215827@nixpkgs.nixlore.dev>
In-Reply-To: <236552@nixpkgs.nixlore.dev>
References: <236552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236552#issuecomment-1586215827
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiohttp has flaky tests ([python3.11-aiohttp-3.8.4 on armv7l-linux](https://hydra.armv7l.xyz/build/10685/nixlog/401)). Restarting the build usually fixes the issue.
