From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 00:24:25 +0000
Message-ID: <225220.c1500739901@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500739901
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright there does not seem to be any quick fix here.

I'm running builds of `staging` with and without the Nix-driven bootstrap reverted, and `-v` added to `NIX_CFLAGS_COMPILE`.  I'll `nuke-refs` the resulting logs and look at the diff between them to see what went wrong.  It's clearly something to do with the header search paths, which you can set roughly one bajillion different ways.
