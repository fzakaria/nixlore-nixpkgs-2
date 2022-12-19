From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devd: 0.9 -> unstable-2020-04-27
Date: Mon, 19 Dec 2022 13:35:44 +0000
Message-ID: <206654.c1357683946@nixpkgs.nixlore.dev>
In-Reply-To: <206654@nixpkgs.nixlore.dev>
References: <206654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206654#issuecomment-1357683946
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is kinda unmaintained. Building with head is to reflect some changes since v0.9. It's safe to install devd with `go get github.com/cortesi/devd/cmd/devd` per README.

>  I also don't know what is the nixpkgs policy on including prereleases.

AFAIK, nothing particular. Many unmaintained/deprecated pakcages are handled this way.
