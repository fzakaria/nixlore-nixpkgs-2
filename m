From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add support for build kinds
Date: Mon, 20 Mar 2023 03:57:47 +0000
Message-ID: <221440.c1475582438@nixpkgs.nixlore.dev>
In-Reply-To: <221440@nixpkgs.nixlore.dev>
References: <221440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221440#issuecomment-1475582438
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a few bugs that came up when getting crate2nix tests to pass. Maybe it fixed darwin?

@ofborg build pkgs.tests.buildRustCrate
