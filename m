From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: disable tests on musl
Date: Mon, 19 Sep 2022 09:37:33 +0000
Message-ID: <191884.c1250793415@nixpkgs.nixlore.dev>
In-Reply-To: <191884@nixpkgs.nixlore.dev>
References: <191884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191884#issuecomment-1250793415
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Fixes" tag is a useful convention for identifying fixes for regressions — if you notice that a certain commit has broken your build, you can look for later commits that are marked as "Fixes: <that commit>", and find when the problem has already been solved by a more recent revision.  In Linux, for example, Fixes tags are used to identify candidate commits for backporting. It certainly doesn't hurt anybody to include it, so I'd like to leave it.
