From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjwt: revert approach to conditionally disable test in override; home-assistant: fix build
Date: Mon, 10 May 2021 15:34:59 +0000
Message-ID: <122461.c836848175@nixpkgs.nixlore.dev>
In-Reply-To: <122461@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461#issuecomment-836848175
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was told the check was already evaluated at the time the override happend, so I say we split off pyjwt 1.7.1 as pyjtw_1 and migrate packages that need it to that.

Aaaand that already exists as `python3Packages.pyjwt1`.
