From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.2.3 -> 2.2.4
Date: Tue, 07 Jul 2020 12:35:07 +0000
Message-ID: <92482.c654825507@nixpkgs.nixlore.dev>
In-Reply-To: <92482@nixpkgs.nixlore.dev>
References: <92482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92482#issuecomment-654825507
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked that streaming works with the systemwide libshout as an input (which the mixxx build recognizes as incompatible and uses internal copy instead).

Advantage of this solution is that no action would be needed when libshout containing [bugfix](https://gitlab.xiph.org/xiph/icecast-libshout/-/issues/2308) is released. Disadvantage is that it's less clear which version is used.
