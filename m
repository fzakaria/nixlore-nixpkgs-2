From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: Remove the confdir configure option (fix #121088)
Date: Sun, 05 Dec 2021 01:33:49 +0000
Message-ID: <121247.c986148436@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247#issuecomment-986148436
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream docs have been updated and they now indicate that `-c` accepts a directory rather than a file (and, I think, the fact that passing a file works is an undocumented feature/coincidence), so I think we should switch to `writeTextFile` with `destination` set instead of `writeText`
