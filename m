From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: 0.9.0 -> 0.10.0
Date: Sun, 20 Jun 2021 13:54:13 +0000
Message-ID: <127288.c864558842@nixpkgs.nixlore.dev>
In-Reply-To: <127288@nixpkgs.nixlore.dev>
References: <127288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127288#issuecomment-864558842
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolloch thank you for responding!
If you are interested, cargo recently added a dependency for libiconv for darwin. You'll find it in many places in nixpkgs.
The fix is just a matter of adding something like `++ lib.optional stdenv.isDarwin libiconv;` to the buildInputs.
