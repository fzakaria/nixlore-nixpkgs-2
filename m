From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix cross-compilation
Date: Thu, 21 Jul 2022 08:06:32 +0000
Message-ID: <182175.c1191175942@nixpkgs.nixlore.dev>
In-Reply-To: <182175@nixpkgs.nixlore.dev>
References: <182175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182175#issuecomment-1191175942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I won't be able to use @ofborg to demonstrate that this works, since gtk3 doesn't cross-compile and there is no `top-level.nix` attribute for `gpsd` without `guiSupport` (which would need #182173 anyways).
