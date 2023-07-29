From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sat, 29 Jul 2023 13:51:06 +0000
Message-ID: <245704.r1553286765@nixpkgs.nixlore.dev>
In-Reply-To: <245704@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#pullrequestreview-1553286765
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, +1 for bumping the default (long overdue) but we should keep depending on `wlroots_0_*` as each new `wlroots` release comes with so many breaking changes that (almost) no reverse-dependencies are compatible with the next release.
