From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 10 Aug 2025 16:29:35 +0000
Message-ID: <239198.c3172751560@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3172751560
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did anybody actually measure if the improvements are noticeable?

At least transfer size wise is it noticeable. See the original post for (old, but probably comparable) numbers.

> This is already the case for quite a while though?

In the package, the nixos tests are linked. But I don't see that for the nixos module? After I learned you can add e.g. `meta.maintainers` to nixos modules I assumed you can add tests to nixos modules as well (also based on ofborg's output).

Thanks for notifying the actual maintainers, I missed that!
