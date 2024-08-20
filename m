From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Tue, 20 Aug 2024 07:42:03 +0000
Message-ID: <214906.c2298184180@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2298184180
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try adding wayland-scanner to buildInputs, so pkg-config can discover it?

Idk much about how wine uses wayland-scanner, but why `buildInputs` and not native? Are you sure this isn't just working because strictDeps are off?
