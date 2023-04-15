From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_23: 23.0.1 -> 23.0.2
Date: Sat, 15 Apr 2023 19:39:33 +0000
Message-ID: <225192.c1509940751@nixpkgs.nixlore.dev>
In-Reply-To: <225192@nixpkgs.nixlore.dev>
References: <225192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225192#issuecomment-1509940751
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream doesn't allow version mixing, so we're kinda fucked either way.

What if we revert https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/20069 ? We've been fixing them for ages now without issues.

What if we add the loaders and glvnd to the impure /run/opengl-drivers too?
