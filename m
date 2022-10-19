From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv4 depends on multiple versions of OpenBLAS, segfaults when used with scipy
Date: Wed, 19 Oct 2022 14:06:34 +0000
Message-ID: <196653.c1284076227@nixpkgs.nixlore.dev>
In-Reply-To: <196653@nixpkgs.nixlore.dev>
References: <196653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196653#issuecomment-1284076227
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, this crash happened to me recently, and I bypassed it by adding mkl (different blas provider) through LD_LIBRARY_PATH into my devshell.
