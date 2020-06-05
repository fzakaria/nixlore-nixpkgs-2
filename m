From: "laserbat" <laserbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Fri, 05 Jun 2020 12:04:20 +0000
Message-ID: <89084.c639440644@nixpkgs.nixlore.dev>
In-Reply-To: <89084@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#issuecomment-639440644
X-GitHub-Login: laserbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, current build system for linux doesn't really work without some patching and even with patches provided by some people in pull requests it has certain issues (mainly very slow build time). I rewrote the cmake setup so that's it's quick and painless to build and doesn't need any changes besides downloading VST SDK files.

Anyway, here's the branch in question https://github.com/laserbat/airwindows/tree/new_build

I do plan to keep it up to date. I'll set up a cron script that merges new changes from upstream into this branch, since upstream author only changes source files and not build configuration.

Hope this helps.
