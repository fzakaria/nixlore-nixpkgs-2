From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: REQUEST: Add the Taichi Python package
Date: Sat, 20 May 2023 06:15:07 +0000
Message-ID: <143181.c1555673972@nixpkgs.nixlore.dev>
In-Reply-To: <143181@nixpkgs.nixlore.dev>
References: <143181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143181#issuecomment-1555673972
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent some time on this, and found that `taichi` should be compiled by `clang` instead of `gcc`. Is there any way for a python package built by `buildPythonPackage` to modify `stdenv` so that it can be built with `clang` ?
