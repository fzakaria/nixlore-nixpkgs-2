From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Sat, 27 Aug 2022 14:41:11 +0000
Message-ID: <185723.c1229205356@nixpkgs.nixlore.dev>
In-Reply-To: <185723@nixpkgs.nixlore.dev>
References: <185723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185723#issuecomment-1229205356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `fetchzip` is OK in this aspect and very close in `fetchTarball` in what it does (hashing unpacked archive).  But I'd recommend its specializations like `fetchFromGitHub` (for cases where they apply).
