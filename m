From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix build with updated Darwin stdenv
Date: Tue, 13 Jun 2023 16:48:56 +0000
Message-ID: <234868.c1589681928@nixpkgs.nixlore.dev>
In-Reply-To: <234868@nixpkgs.nixlore.dev>
References: <234868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234868#issuecomment-1589681928
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, rav1e uses `buildRustPackage`. Try also overriding the `stdenv` in the `rustPkatform` it’s using.
