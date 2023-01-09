From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:07:14 +0000
Message-ID: <209171.c1375761627@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375761627
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using it via `colima`? If so, you need to replace the `lima` derivation that `colima` is using, as well.

I've ginned something up here in our overlay, and it works with `vz` in `colima`, which I've verified by creating `--vmtype vz` containers with `colima` 0.5.2:

https://github.com/hackworthltd/hacknix/blob/7bfc5c68c04f81f7cdef608eda668e1ed55832c1/nix/overlays/200-lima.nix
