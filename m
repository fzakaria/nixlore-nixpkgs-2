From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles.packages: fix an edge case
Date: Sun, 16 Aug 2020 10:27:14 +0000
Message-ID: <95565.c674509043@nixpkgs.nixlore.dev>
In-Reply-To: <95565@nixpkgs.nixlore.dev>
References: <95565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95565#issuecomment-674509043
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems useful. We should probably still add more checking code to `symlinkJoin`, but this PR adding a comment is a good start.
