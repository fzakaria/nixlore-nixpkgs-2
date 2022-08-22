From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 8.5.0 -> 8.6.0, bugfixes
Date: Mon, 22 Aug 2022 20:42:52 +0000
Message-ID: <187211.c1222987512@nixpkgs.nixlore.dev>
In-Reply-To: <187211@nixpkgs.nixlore.dev>
References: <187211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187211#issuecomment-1222987512
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increased the memory so the test won't timeout on `aarch64-linux`. Also, shutdown doesn't seem to work on `aarch64-linux`, so we just destroy the domain.
