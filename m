From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.9.1 -> 0.9.4
Date: Wed, 09 Jun 2021 13:29:45 +0000
Message-ID: <125653.c857695540@nixpkgs.nixlore.dev>
In-Reply-To: <125653@nixpkgs.nixlore.dev>
References: <125653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125653#issuecomment-857695540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused why it needs the linker `aarch64-linux-gnu-gcc` when the target is `aarch64-unknown-linux-gnu

Yeah, I think normally this is only required for cross compiling.

> I'm wondering if it's an issue caused the version update to the libc crate in just, or if this an issue across all rust aarch64 builds with rust ?

Can't tell you.
