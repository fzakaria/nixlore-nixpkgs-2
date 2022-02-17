From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Thu, 17 Feb 2022 20:13:09 +0000
Message-ID: <160152.c1043380478@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1043380478
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar @michaelld I've just checked #160121 and it doesn't build on `aarch64-darwin` I'm afraid.  I've also replaced the `cpu_features` submodule that volk uses with the very latests commits on the `main` branch.  That doesn't seem to work either.  It looks like `cpu_features` needs more fixes before this works.
