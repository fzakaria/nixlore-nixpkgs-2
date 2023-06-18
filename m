From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sun, 18 Jun 2023 01:06:02 +0000
Message-ID: <211672.c1595914243@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1595914243
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I like variable fonts and am broadly in favour of keeping them as the default, and would personally prefer stricter inclusion standards than nixpkgs currently has, I think "a version of one of the most popular, high-coverage open source fonts that works with a long tail of other software we package, some actively maintained, that doesn't support variable fonts and is unlikely to for some time" is probably more useful than the majority of packages in nixpkgs. Especially since it worked fine before.

For what it's worth, Fedora (which [was among the first to default to the variable font versions](https://fedoraproject.org/wiki/Changes/VariableNotoFonts)) still offers non-`vf` packages with the separate weights.
