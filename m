From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas-reference: 3.8.0 -> 3.10.0
Date: Sat, 03 Jul 2021 18:58:28 +0000
Message-ID: <129060.c873454590@nixpkgs.nixlore.dev>
In-Reply-To: <129060@nixpkgs.nixlore.dev>
References: <129060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129060#issuecomment-873454590
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note in digging into this I've realized that upstream have switched their make variables from `ARCH` and `ARCHFLAGS` to `AR` and `ARFLAGS`, so it's a bit of a miracle it's working on any platform.
