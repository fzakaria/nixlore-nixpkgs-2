From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Sun, 20 Aug 2023 15:18:59 +0000
Message-ID: <250306.c1685310251@nixpkgs.nixlore.dev>
In-Reply-To: <250306@nixpkgs.nixlore.dev>
References: <250306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250306#issuecomment-1685310251
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if it's really better to keep patching 0.9.6 or updating directly to 1.0.0-alpha.5 in unstable and do a backport. Sure there are quite [some code changes](https://github.com/phiresky/ripgrep-all/compare/v0.9.6...v1.0.0-alpha.5) but if this issue went unnoticed all this time, the likelihood we'll actually break someone's usage is pretty low.
