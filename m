From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Thu, 07 Sep 2023 21:46:44 +0000
Message-ID: <253914.c1710808227@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1710808227
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approach might be just to build the `c_helper.so` with `gcc` and the same flags as in the `__init__.py`, not running the Python script at all.
