From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: init at v0.31.0
Date: Sun, 19 Jul 2020 16:08:06 +0000
Message-ID: <93330.c660669037@nixpkgs.nixlore.dev>
In-Reply-To: <93330@nixpkgs.nixlore.dev>
References: <93330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93330#issuecomment-660669037
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails because vendorSha256 is missing. modSha256 will be removed with the next release. See: #89454

I see. I tested the build only with : `nix-env -f $NIXPKGS  -i kpt`
From a stable channel.

Is it possible to test the build fast without using `nixos-rebuild build``on my git branch of nixpkgs ?
