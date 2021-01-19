From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Tue, 19 Jan 2021 06:26:41 +0000
Message-ID: <109798.c762630167@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762630167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting observation:

Running `nix-shell --pure -p mindustry --run mindustry -I nixpkgs=channel:nixos-unstable` in my home directory will produce a `sprites` directory, a `libsdl-arc64.so` file and then crash. Running the same thing in any other directory I tested did not produce `sprites` or `libsd-arc64.so` and did not crash.

And yes, it does work with `--pure` for me, so that should not be a problem.
