From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Mon, 06 Nov 2023 11:03:03 +0000
Message-ID: <258833.c1794569091@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1794569091
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you're talking about https://github.com/NixOS/nixpkgs/pull/243242?

I just checked and the revert does have a few conflicts but those look trivial to resolve.

Anywho, you can also confirm it's the cause by testing using a3142916520491f6b0ad4377f162f32fadd82cd7 and its first parent 981538cca38685a5bb4b5794f33505bb64b520ba. The former should have the issue while the latter shouldn't.
