From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:39:44 +0000
Message-ID: <248547.rc1511701915@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511701915
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

On the second thought, I'd vote for adding a top-level attribute (analogous to `glibc-ld-fallback` in the linked [snippet](https://gist.github.com/SomeoneSerge/ea04b4fce1ff977f5675fad17e058f7a)) so that the CI would signal us if the patch rots
