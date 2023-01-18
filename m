From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: treewide rewrite of `data/fonts` to use stdenvNoCC
Date: Wed, 18 Jan 2023 18:48:39 +0000
Message-ID: <211429.c1387573861@nixpkgs.nixlore.dev>
In-Reply-To: <211429@nixpkgs.nixlore.dev>
References: <211429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211429#issuecomment-1387573861
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends. Sometimes `fetchurl` a tarball is not fixed because the tarball is generated on the fly, and any change on timestamps will change the checksum.

For these cases `fetchzip` is recommended.

P.S.: afaicrwmbm, `fetchFromGitHub` uses `fetchzip`.
