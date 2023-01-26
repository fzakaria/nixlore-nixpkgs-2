From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatrie: depend on libiconv unconditionally
Date: Thu, 26 Jan 2023 11:12:02 +0000
Message-ID: <212758.c1404859302@nixpkgs.nixlore.dev>
In-Reply-To: <212758@nixpkgs.nixlore.dev>
References: <212758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212758#issuecomment-1404859302
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wasn't sure if the authors would instead prefer a quick fix on `master`, e.g. `lib.optional (!stdenv.isLinux)`
