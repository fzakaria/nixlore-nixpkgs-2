From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 18:23:36 +0000
Message-ID: <209100.c1373982807@nixpkgs.nixlore.dev>
In-Reply-To: <209100@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#issuecomment-1373982807
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > CC @risicle can you test `aarch64-darwin`?
> 
> I can test aarch64-linux (building now) and x86_64 darwin.

I did test `x86_64-darwin` already, but double-checking is always good.

Do we know anyone that could test `aarch64-darwin`? The build seems successfully in CI though, the errors are related to other libraries that the Python tests runs that are already probably broken anyway.
