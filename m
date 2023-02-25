From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depend on mesa less
Date: Sat, 25 Feb 2023 13:08:56 +0000
Message-ID: <218058.c1445117486@nixpkgs.nixlore.dev>
In-Reply-To: <218058@nixpkgs.nixlore.dev>
References: <218058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218058#issuecomment-1445117486
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed SDL2 and qemu do have a dependency on libgbm it seems.

egl-wayland does not depend on libgbm though, so that can at least be fixed but this PR has lost its purpose.

I've opened https://github.com/NixOS/nixpkgs/issues/218232
