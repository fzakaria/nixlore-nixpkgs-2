From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 10:46:20 +0000
Message-ID: <246253.r1554448325@nixpkgs.nixlore.dev>
In-Reply-To: <246253@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#pullrequestreview-1554448325
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely convinced that `nscq` is so tightly integrated that it needs to be bundled into the driver directly, especially since it seems to mostly be a normal library that uses private apis like `nvidia-persistenced` does.
