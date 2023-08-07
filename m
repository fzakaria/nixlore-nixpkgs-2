From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dae: init
Date: Mon, 07 Aug 2023 11:42:18 +0000
Message-ID: <247358.c1667700754@nixpkgs.nixlore.dev>
In-Reply-To: <247358@nixpkgs.nixlore.dev>
References: <247358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247358#issuecomment-1667700754
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I suggest now is to invert the two latest commits, because in a certain sense the commit that sets `meta.mainProgram` is a dependency of the one creating `nixos/dae`.
