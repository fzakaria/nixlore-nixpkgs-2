From: "jmoh932" <jmoh932@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OSX Cocoa application with go_1_{18,19} will failed
Date: Sat, 14 Jan 2023 02:31:05 +0000
Message-ID: <210558.c1382639254@nixpkgs.nixlore.dev>
In-Reply-To: <210558@nixpkgs.nixlore.dev>
References: <210558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210558#issuecomment-1382639254
X-GitHub-Login: jmoh932
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @wegank , that seems work for me. Also additionally, we should remove `clang` dependency, seems `apple_sdk_11_0.stdenv` got the right `clang` wrapped.

And do we have any idea of the root cause? My original build file only needs to remove an unnecessary and useless `go_1_19` package, that's weird.
