From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: fix wrapper shebang when cross-compiling
Date: Mon, 05 Oct 2020 16:03:08 +0000
Message-ID: <99532.c703728148@nixpkgs.nixlore.dev>
In-Reply-To: <99532@nixpkgs.nixlore.dev>
References: <99532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99532#issuecomment-703728148
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/blob/0794fb0419cb0bc1622905b281e0699b9c2f9e3c/pkgs/top-level/all-packages.nix#L458

`nativeBuildInputs` should give you the true runtime shell, and `depsBuildBuild` should give you the build-time shell.
