From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cava: add SDL2 library, Pipewire and OpenGL during build
Date: Fri, 08 Sep 2023 22:53:20 +0000
Message-ID: <249930.c1712312060@nixpkgs.nixlore.dev>
In-Reply-To: <249930@nixpkgs.nixlore.dev>
References: <249930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249930#issuecomment-1712312060
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there any particular reason that the pipewire support is gated behind a withPipewire here? It would be nice to have it built with support by default (or find a way to expose it better) to avoid issues like https://github.com/NixOS/nixpkgs/issues/237498 and https://github.com/NixOS/nixpkgs/issues/249876. Or is there a place to document this flag to make it more obvious?
