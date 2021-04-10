From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2/OVMF: add hooks for building for IA32 on 64bit stdenv
Date: Sat, 10 Apr 2021 09:01:59 +0000
Message-ID: <118991.c817104221@nixpkgs.nixlore.dev>
In-Reply-To: <118991@nixpkgs.nixlore.dev>
References: <118991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118991#issuecomment-817104221
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`assert crossIa32 == false || (stdenv.isi686 || stdenv.isx86_64);` could just be `assert crossIa32 == false || stdenv.isx86_64;` but I'll leave it for now.
