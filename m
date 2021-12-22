From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server-0.36.2 not supported for interpreter python3.9 on Nixos 21.11?
Date: Wed, 22 Dec 2021 23:01:00 +0000
Message-ID: <151659.c999929778@nixpkgs.nixlore.dev>
In-Reply-To: <151659@nixpkgs.nixlore.dev>
References: <151659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151659#issuecomment-999929778
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the issue is specific to NixOS, it looks like the repo hasn't been updated in a year (and probably doesn't support Python 3.9 upstream).

The community fork is available at `python-lsp-server`, maybe we should alias `python-language-server` to that now that Plantir's version is completely broken on the latest version of Python?
