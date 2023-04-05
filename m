From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.8.1 -> 1.9.0
Date: Wed, 05 Apr 2023 00:42:50 +0000
Message-ID: <220974.c1496774119@nixpkgs.nixlore.dev>
In-Reply-To: <220974@nixpkgs.nixlore.dev>
References: <220974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220974#issuecomment-1496774119
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been using this locally on x86_64-linux for a couple days, works excellent. the [x86_64-darwin build](https://logs.nix.ci/?key=nixos/nixpkgs.220974&attempt_id=d89b4e98-ea7c-4ac4-9684-46eb352100b7) is expected to fail, because qtwebengine explicitly doesn't support that architecture.

~~any _trusted users_ reading this: mind invoking ofborg with `build jellyfin-media-player`? that should at least show us that aarch64-darwin build is good.~~ oh, aarch64-darwin was never supported by jellyfin.

~~assuming aarch64-darwin is good,~~ LGTM 👍️
