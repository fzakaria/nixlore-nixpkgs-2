From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wafHook: always enable parallel building
Date: Sat, 30 Oct 2021 01:11:50 +0000
Message-ID: <136641.c955120054@nixpkgs.nixlore.dev>
In-Reply-To: <136641@nixpkgs.nixlore.dev>
References: <136641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136641#issuecomment-955120054
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is same as in cmake:
https://github.com/NixOS/nixpkgs/blob/a8f9539d0171a5ae9285692805c0b206cfee9fde/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L124-L127
so must be good.

One thing: this needs to be rebased to staging, and, if possible, I would add a mention to the release notes.
