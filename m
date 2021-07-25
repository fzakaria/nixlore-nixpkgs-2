From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 17:49:08 +0000
Message-ID: <131493.c886235981@nixpkgs.nixlore.dev>
In-Reply-To: <131493@nixpkgs.nixlore.dev>
References: <131493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493#issuecomment-886235981
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that previously we used bundled versions of optional packages `jreality` and `libnormaliz`. A side effect of switching to the minimal tarball is that we no longer do that. If that's a problem, we can hold this update for now until I package those two libraries.
