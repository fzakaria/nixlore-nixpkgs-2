From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: 0.13.8 -> 0.14.2
Date: Wed, 03 Mar 2021 21:11:55 +0000
Message-ID: <112701.c790057965@nixpkgs.nixlore.dev>
In-Reply-To: <112701@nixpkgs.nixlore.dev>
References: <112701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112701#issuecomment-790057965
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems sensible to disable FastAPI as it has been stuck at `0.13.x` of Starlette for quite some time. FastAPI also fixes the exact Starlette bug fix version, which doesn't work well with Nixpkgs. There is an open [FastAPI PR](https://github.com/tiangolo/fastapi/pull/2335) that hasn't been reviewed since December. So, I'm in favor of disabling FastAPI and updating Starlette especially if Starlette's dependencies are blocked.
