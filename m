From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Sat, 13 Feb 2021 23:12:18 +0000
Message-ID: <112989.c778691565@nixpkgs.nixlore.dev>
In-Reply-To: <112989@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#issuecomment-778691565
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @JohnAZoidberg Thanks to both of you for reviewing this.
I modified the wrong line.
The updated commit should be testable with `nix-build -E "with import ./. {}; beam.interpreters.erlang.override { openssl = openssl_1_1; }"`
