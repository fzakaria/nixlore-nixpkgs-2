From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.protobuf: fix cross-compilation
Date: Wed, 30 Sep 2020 04:52:59 +0000
Message-ID: <99141.c701155191@nixpkgs.nixlore.dev>
In-Reply-To: <99141@nixpkgs.nixlore.dev>
References: <99141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99141#issuecomment-701155191
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may fail:

@ofborg build pkgsCross.armv7l-hf-multiplatform.python3Packages.protobuf
