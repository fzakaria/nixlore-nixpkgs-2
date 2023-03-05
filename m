From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sun, 05 Mar 2023 13:05:40 +0000
Message-ID: <219400.c1455086876@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1455086876
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked that:
- with just the first commit I get source file info when running `start` in gdb on neovim-unwrapped
- I get symbols for libuv with `info shared` in gdb on cmake
