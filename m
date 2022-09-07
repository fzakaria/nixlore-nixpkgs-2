From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ronn:_0.7.3_=E2=86=92_0.9.1?=
Date: Wed, 07 Sep 2022 11:43:24 +0000
Message-ID: <169617.c1239281311@nixpkgs.nixlore.dev>
In-Reply-To: <169617@nixpkgs.nixlore.dev>
References: <169617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169617#issuecomment-1239281311
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am debugging now, but it seems I had some markdown that used github style raw triple quotes and they no longer render the same way. I can see that ronn didn't support those to begin with so my guess is ronn treats them as 3 different quote blocks while ronn-ng doesn't treat them as a quote block at all.

This might be my mistake but the general issue I had is swapping a project for a fork without changing the name doesn't quite sit right with me. It seems like the fork doesn't respect backwards compatibility...
