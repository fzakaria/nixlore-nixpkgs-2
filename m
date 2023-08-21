From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tint2: 17.0.2 -> 17.1.3, switch to fork, fix compatibility with glib >= 2.76
Date: Mon, 21 Aug 2023 06:14:50 +0000
Message-ID: <244547.c1685713549@nixpkgs.nixlore.dev>
In-Reply-To: <244547@nixpkgs.nixlore.dev>
References: <244547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244547#issuecomment-1685713549
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. This version itself segfaults on startup for me. Using the `o9000` version with the patch from [here](https://bbs.archlinux.org/viewtopic.php?pid=2090946#p2090946) works fine for me, I'll see if I can `git bisect` the issue later...
