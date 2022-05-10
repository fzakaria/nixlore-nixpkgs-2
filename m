From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Tue, 10 May 2022 21:24:30 +0000
Message-ID: <172391.c1122882551@nixpkgs.nixlore.dev>
In-Reply-To: <172391@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#issuecomment-1122882551
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh glad to see this cleaned up finally!! But I am afraid most of these `stdenv.glibc` should become `stdenv.cc.libc` not `glibc`.
