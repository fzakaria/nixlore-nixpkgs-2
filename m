From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Sat, 10 Jan 2026 07:18:43 +0000
Message-ID: <220990.c3732050021@nixpkgs.nixlore.dev>
In-Reply-To: <220990@nixpkgs.nixlore.dev>
References: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990#issuecomment-3732050021
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I did ulimit -n 65535, sudo nixos-rebuild  still failed with too many open files.
but nixos-rebuild without sudo works
