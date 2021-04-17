From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Sat, 17 Apr 2021 09:37:43 +0000
Message-ID: <119618.c821796799@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-821796799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If e2p is in the package itself maybe we need to add its directory back to the rpath? It seems to load it in a `dlopen` like manner.
`LD_DEBUG=libs ls -la` might help.
