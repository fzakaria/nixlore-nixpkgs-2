From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 16:17:00 +0000
Message-ID: <100655.c768397959@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768397959
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should still be a symlink when pressure-vessel bind-mounts /nix, so whatever the pressure-vessel container puts at /etc/ld.so.cache should be read by it

Oh, sorry, so you're creating a symlink `/nix/blahblahblah/ld.so.cache -> /etc/ld.so.cache`, and your glibc is hard-coded to read `/nix/blahblahblah/ld.so.cache`? Yes, that should work. Sorry I didn't understand this at first!
