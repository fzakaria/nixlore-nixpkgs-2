From: "tarik02" <tarik02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sun, 23 May 2021 08:55:10 +0000
Message-ID: <122420.c846528447@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846528447
X-GitHub-Login: tarik02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkihiroSuda Here is virtfs-proxy-helper for Darwin: https://github.com/Tarik02/qemu/commit/d0bcdb03394579d87e94bef154b8012fc8448903

To be honest, it was not enough tested and it has lesser security restrictions than the one on Linux. But for using projects like Lima, this should be enough.
