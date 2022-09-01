From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.python3Packages.cffi passes -I${buildPackages.python}/include to gcc
Date: Thu, 01 Sep 2022 02:20:57 +0000
Message-ID: <186525.c1233656974@nixpkgs.nixlore.dev>
In-Reply-To: <186525@nixpkgs.nixlore.dev>
References: <186525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186525#issuecomment-1233656974
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check whether this problem still occurs in staging? I think https://github.com/NixOS/nixpkgs/commit/2e7c3920a07136c9b7321ba7b24dbdf5528d533f should fix this.
