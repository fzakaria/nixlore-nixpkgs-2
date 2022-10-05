From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: set -DENABLE_JOURNALD_LOG=OFF if !systemdSupport
Date: Wed, 05 Oct 2022 22:35:51 +0000
Message-ID: <179391.c1269057689@nixpkgs.nixlore.dev>
In-Reply-To: <179391@nixpkgs.nixlore.dev>
References: <179391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179391#issuecomment-1269057689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not test, can we also [remove `-DUSE_SYSTEMD=OFF`](https://github.com/WebKit/WebKit/commit/f1ff3cc0f546a69f2869447bb583f2a5e1d0b755)?

Indeed, we can.
