From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: use ghostscript-fonts for letter avatars
Date: Fri, 24 Sep 2021 05:48:06 +0000
Message-ID: <138823.c926363241@nixpkgs.nixlore.dev>
In-Reply-To: <138823@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823#issuecomment-926363241
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, depending on what «optimise» means. Current Nixpkgs `master` branch is behind on fixing https://bugs.ghostscript.com/show_bug.cgi?id=704342 and I have tried to create a Postscript file starting `xterm` in `-dSAFER` mode using that bug and rename it to `a.png` and run `imagemagickBig` from `master` as `convert a.png b.png`. Indeed, I get an XTerm.

Postscript is a full programming language, and the `-dSAFER` in Ghostscript seems to get vulnerabilities reported periodically.
