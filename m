From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.6 -> 16.2.7
Date: Thu, 30 Dec 2021 10:13:00 +0000
Message-ID: <149766.c1002960657@nixpkgs.nixlore.dev>
In-Reply-To: <149766@nixpkgs.nixlore.dev>
References: <149766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149766#issuecomment-1002960657
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is actually that LevelDB got updated and this disabled RTTI (look for "typeinfo", quite early in the log). I fixed this on master already but it hasn't made it into nixos-unstable yet.
