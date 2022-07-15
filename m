From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscriptenStdenv: document .emscriptencache
Date: Fri, 15 Jul 2022 07:29:58 +0000
Message-ID: <181363.c1185261182@nixpkgs.nixlore.dev>
In-Reply-To: <181363@nixpkgs.nixlore.dev>
References: <181363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181363#issuecomment-1185261182
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, maybe we should document that CMake will *not* override the `configurePhase` with this stdenv?

Wondering if we can just make a wrapper around cmake to `emcmake cmake`, to reuse the `cmakeConfigurePhase`.
