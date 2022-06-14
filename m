From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 14 Jun 2022 08:31:42 +0000
Message-ID: <175358.c1154879986@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1154879986
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If no one can help here marking it broken is fine @NixOS/darwin-maintainers

If updating `emscripten` to a newer version prevent it to work on darwin-x86_64, maybe we should report the issue upstream and keep the current version?

Is there a rule written about how to handle this case for multiple architectures? Are there different tiers support (like tier1 = linux amd64, tier 2 = linux arm64, tier 3 = darwin) that would allow to merge a commit breaking a lower tier at the benefit of an upper tier.

When you start supporting many architectures and OS, it's normal to make concessions for less used systems in favor to the more mainstream one if we don't want to multiply packages versions to keep compatibility everywhere.
