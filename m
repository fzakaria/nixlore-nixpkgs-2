From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcHEAD can not be built on aarch64-linux
Date: Sun, 24 May 2020 08:43:38 +0000
Message-ID: <88738.c633199150@nixpkgs.nixlore.dev>
In-Reply-To: <88738@nixpkgs.nixlore.dev>
References: <88738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88738#issuecomment-633199150
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I ran into it when I was trying to compile the linear haskell fork, where I just changed the src attribute for the ghcHEAD attribute, and noticed that regular ghcHEAD had the exact same problem.

I assume you're talking about @ggreif, since he updated ghcHEAD last.
