From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in targetPackages.stdenv for LLVM cross targets
Date: Fri, 12 Mar 2021 09:22:29 +0000
Message-ID: <115348.c797357124@nixpkgs.nixlore.dev>
In-Reply-To: <115348@nixpkgs.nixlore.dev>
References: <115348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115348#issuecomment-797357124
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was able to work around this by late-binding the toolchain at build-time.
