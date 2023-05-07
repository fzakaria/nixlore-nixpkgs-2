From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 07 May 2023 17:50:51 +0000
Message-ID: <226006.c1537503346@nixpkgs.nixlore.dev>
In-Reply-To: <226006@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#issuecomment-1537503346
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense to me that an LTS version of a package, in this case `gnupg22` depends on other LTS packages, here `libgcrypt_1_8`, rather than current versions.

ℹ️ https://github.com/NixOS/nixpkgs/pull/230553
