From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_rocm_and_hip:_4.3.1_=E2=86=92_4.5.2?=
Date: Wed, 15 Dec 2021 00:17:44 +0000
Message-ID: <150767.c994161072@nixpkgs.nixlore.dev>
In-Reply-To: <150767@nixpkgs.nixlore.dev>
References: <150767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150767#issuecomment-994161072
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve not yet had a chance to build or run this, but many of the changes look very positive! Thank you! Something missing here as compared to what I [did in the overlay](https://github.com/acowley/nixos-rocm/commit/1791f0f45ee1195ef7bd326d8dcb77ec6c51ee15) is to move `rocm-opencl-runtime` from Python 2 to 3.  I don’t think that change caused any trouble, and it will help address the nixpkgs [migration](https://github.com/NixOS/nixpkgs/issues/148779) from 2 to 3.
