From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Tue, 24 Aug 2021 21:33:36 +0000
Message-ID: <94952.c904992094@nixpkgs.nixlore.dev>
In-Reply-To: <94952@nixpkgs.nixlore.dev>
References: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-904992094
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem: since https://github.com/libjpeg-turbo/libjpeg-turbo/commit/399aa374bd4778377c7d1b90658ea40da0ef38d6 `libjpeg-turbo` is broken on `i686-linux`.

`cmakeFlags = [ "-DCMAKE_OSX_ARCHITECTURES="` does fix the build, but it would be much better if OSX featues won't leak into Linux at all.
