From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.upstreamStackHpackVersion: init
Date: Sun, 16 Jul 2023 12:41:00 +0000
Message-ID: <243798.c1637074783@nixpkgs.nixlore.dev>
In-Reply-To: <243798@nixpkgs.nixlore.dev>
References: <243798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243798#issuecomment-1637074783
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann This uses your idea of a FOD in order to download the upstream `stack` binary without requiring updating the hash on every stack release.  Seems like it works pretty well.

@ofborg build tests.haskell.upstreamStackHpackVersion
