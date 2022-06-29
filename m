From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: fix build for non-glibc platforms
Date: Wed, 29 Jun 2022 17:43:04 +0000
Message-ID: <179556.c1170289903@nixpkgs.nixlore.dev>
In-Reply-To: <179556@nixpkgs.nixlore.dev>
References: <179556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179556#issuecomment-1170289903
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I guess this only fixes libv4l, not the full v4l-utils (because the full build uses non-Musl-compatible dependencies).
