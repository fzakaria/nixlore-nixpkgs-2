From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Thu, 09 Mar 2023 21:24:22 +0000
Message-ID: <220310.c1462844162@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#issuecomment-1462844162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of https://github.com/NixOS/nixpkgs/pull/220374

This allowed to drop the `buildPackages.` prefix from `perl`.  The addition of `buildPackages.stdenv.cc` is still necessary however.
