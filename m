From: "zecakeh" <zecakeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Sat, 18 Feb 2023 18:02:55 +0000
Message-ID: <216770.c1435729166@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1435729166
X-GitHub-Login: zecakeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `Cargo.toml` it is the minimum version we want to use. The pinned version (the one that is compiled) is in `Cargo.lock`, and it is currently [`0.5.5`](https://gitlab.gnome.org/GNOME/fractal/-/blob/main/Cargo.lock#L2002) on `main`. This issue should have been fixed in `gtk-rs 0.5.3`.

I don't know much about packaging for Nix but looking at the diff you posted , have you tried with the whole commit hash? Also don't you need to update the sha256 hash?
