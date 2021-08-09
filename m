From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim master crashes when spawning a process from libuv
Date: Mon, 09 Aug 2021 19:33:44 +0000
Message-ID: <132433.c895485747@nixpkgs.nixlore.dev>
In-Reply-To: <132433@nixpkgs.nixlore.dev>
References: <132433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132433#issuecomment-895485747
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just edited my previous message to make it clearer that there may be a mismatch between the flake dependencies and the one  recommended in neovim's build system. For instance the bundled ones uses libuv 1.34 https://github.com/neovim/neovim/blob/master/third-party/CMakeLists.txt#L152 but the flake uses 1.42. 
 I run master and haven't noticed that kind of crash but if the issue is confirmed we could update the flake.
