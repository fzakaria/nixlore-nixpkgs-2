From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Wed, 18 Oct 2023 21:15:27 +0000
Message-ID: <233628.c1769332389@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1769332389
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Dropped the bindgen wrapper, since Meson now supports specifying bindgen clang arguments.  rust.lib is no longer completely obsolete, due to the addition of rust.lib.envVars in the meantime, which wouldn't make sense to move to lib.
