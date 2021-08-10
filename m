From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio, libcef: support aarch64
Date: Tue, 10 Aug 2021 21:26:33 +0000
Message-ID: <133428.c896326355@nixpkgs.nixlore.dev>
In-Reply-To: <133428@nixpkgs.nixlore.dev>
References: <133428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133428#issuecomment-896326355
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~cc @puffnfresh as maintainer of libcef: just so you're aware, nixpkgs libcef only builds on x86_64. It can probably be fixed; it appears spotify offers libcef builds for other architectures and the nix expression is just hardcoded to grab the x86_64 one.~~ done
