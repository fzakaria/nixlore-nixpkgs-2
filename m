From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 0.3.3 -> 0.3.4
Date: Sun, 01 May 2022 00:54:41 +0000
Message-ID: <171025.c1114086964@nixpkgs.nixlore.dev>
In-Reply-To: <171025@nixpkgs.nixlore.dev>
References: <171025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171025#issuecomment-1114086964
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could just be my setup, but my macos 10.15 machine does _not_ like the parallel tests. Hangs forever. Everything passes if I comment out `pytest-xdist` though.
> 
> `nixpkgs-review` happy on nixos x86_64 though.

Cool, it's not essential so I'll remove `pytest-xdist`.
