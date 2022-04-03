From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CompressRawZlib: 2.101 -> 2.103
Date: Sun, 03 Apr 2022 22:03:50 +0000
Message-ID: <167080.c1086958341@nixpkgs.nixlore.dev>
In-Reply-To: <167080@nixpkgs.nixlore.dev>
References: <167080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167080#issuecomment-1086958341
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled zlib for this module contains a patch to deal with crc errors. Should we consider https://github.com/madler/zlib/commit/ec3df00224d4b396e2ac6586ab5d25f673caa4c2 in our `zlib` as well?
