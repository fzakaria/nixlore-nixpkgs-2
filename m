From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: disable tests which fail in the sandbox (no uid==1000)
Date: Sat, 14 Jan 2023 05:24:09 +0000
Message-ID: <210111.c1382665378@nixpkgs.nixlore.dev>
In-Reply-To: <210111@nixpkgs.nixlore.dev>
References: <210111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210111#issuecomment-1382665378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah both of my build clusters (`x86_64-linux` and `powerpc64le-linux`) have made it past one build of `coreutils` without this, so I'll probably just close this and call it a heisenbug.
