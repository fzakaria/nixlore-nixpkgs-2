From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: disable glx on darwin by default
Date: Sat, 01 Jan 2022 21:18:15 +0000
Message-ID: <152995.c1003620423@nixpkgs.nixlore.dev>
In-Reply-To: <152995@nixpkgs.nixlore.dev>
References: <152995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152995#issuecomment-1003620423
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked back to master, this builds for me, macos 10.15, nixos x86_64 & aarch64.

Output on macos still appears to retain a reference to mesa though. Perhaps this is fixed in staging?
