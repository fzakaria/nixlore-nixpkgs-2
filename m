From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: fails to start on aarch64
Date: Mon, 27 Sep 2021 13:52:54 +0000
Message-ID: <119687.c927896765@nixpkgs.nixlore.dev>
In-Reply-To: <119687@nixpkgs.nixlore.dev>
References: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687#issuecomment-927896765
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is incompatible with nodejs afaik, because its JIT relies on the fact it can rewrite the program's code dynamically.

Indeed! I see mentions of this elsewhere, e.g. [here](https://lists.archlinux.org/pipermail/arch-commits/2021-July/1026311.html) and [here](https://github.com/netdata/netdata/issues/773). I'll send a PR.
