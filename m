From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 11:55:55 +0000
Message-ID: <221419.c1471819074@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471819074
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `SOURCE_DATE_EPOCH` to `0` during the fixup phase does indeed fix the problem.
