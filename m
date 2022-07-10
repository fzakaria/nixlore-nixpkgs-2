From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Sun, 10 Jul 2022 18:46:45 +0000
Message-ID: <94555.c1179779262@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-1179779262
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems much easier to drop Conan and Cmake and write a plain build script in Meson (which handles QT and GRPC dependencies magically):

https://gist.github.com/kvtb/7c13664108b61a01efcdc51df782dd24
