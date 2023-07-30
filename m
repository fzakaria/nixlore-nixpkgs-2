From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aarch64-linux` bootstrap failure on `patchelf`: undefined reference to `__aarch64_ldadd4_acq_rel'
Date: Sun, 30 Jul 2023 06:56:06 +0000
Message-ID: <246147.c1657060940@nixpkgs.nixlore.dev>
In-Reply-To: <246147@nixpkgs.nixlore.dev>
References: <246147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657060940
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing attribute is `stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.patchelf`.
