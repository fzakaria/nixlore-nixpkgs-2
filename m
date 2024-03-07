From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 07 Mar 2024 16:33:57 +0000
Message-ID: <254801.c1983945242@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1983945242
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FreeBSD has excellent kernel ABI backward compatibility, a fact that seems to be obscured by decades of misinformation.

I guess it doesn't help that BSDs share _some_ parts of the system construction practices, but are very different in the other parts. 

https://wiki.freebsd.org/BinaryCompatibility indeed looks like it targets absolute userland interface stability, and achieves it to the level comparable of Linux…
