From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Sat, 05 Aug 2023 21:00:02 +0000
Message-ID: <246690.c1666604285@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#issuecomment-1666604285
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for objecting, I objected to cross-compilation being the pre-configured semantics in the image generation. That's because every one of those image builders are made under the assumption that they are done through a native build. Though I left unsaid that if needed, a cross-compilation can be configured within the modules system.
