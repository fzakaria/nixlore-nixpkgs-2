From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Sun, 14 Feb 2021 07:47:24 +0000
Message-ID: <112989.c778741575@nixpkgs.nixlore.dev>
In-Reply-To: <112989@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#issuecomment-778741575
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 sorry about that, fixed!
new way to test is `nix-build -E "with import ./. {}; erlang.override { opensslPackage = openssl_1_1; }"`
