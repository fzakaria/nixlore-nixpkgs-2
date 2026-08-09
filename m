From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Sun, 09 Aug 2026 20:23:09 +0000
Message-ID: <225601.c5233669133@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-5233669133
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've done the following things:

- rebased on an up to date master
- fix some deprecated function usage in the tests as a result of the rebase
- renamed `config` to `settings`, this is what's suggested in the docs and what is common for RFC42-compliant freeform options AFAIK
- added a release note into the commit with the refactor
