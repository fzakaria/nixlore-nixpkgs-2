From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Wed, 24 May 2023 22:10:11 +0000
Message-ID: <233838.c1561990800@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838#issuecomment-1561990800
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah cool, yes, those look much nicer than having custom bindgen versions.

Then we can just override bindgen in the kernel derivation to use a
newer clang, like we already do with mesa.
