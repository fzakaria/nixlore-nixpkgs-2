From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland{.bin,-scanner}: Add a pkg-config file for cross-compilation
Date: Wed, 05 May 2021 19:59:01 +0000
Message-ID: <121726.c832968135@nixpkgs.nixlore.dev>
In-Reply-To: <121726@nixpkgs.nixlore.dev>
References: <121726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121726#issuecomment-832968135
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this a bit more and for now it seems like the easiest solution to avoid breaking changes. In the future it might make sense to move `wayland-scanner.pc` from `$dev` to `$bin` but that requires changes to all packages that use `wayland-scanner` (and apart from brute-forcing this with Hydra the tooling for that seems lacking).
