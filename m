From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xnu` not building on aarch64-darwin
Date: Thu, 07 Apr 2022 10:57:20 +0000
Message-ID: <167683.c1091588742@nixpkgs.nixlore.dev>
In-Reply-To: <167683@nixpkgs.nixlore.dev>
References: <167683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167683#issuecomment-1091588742
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did it build before the openssl drop?

I don't think any of the macOS 11 source releases build (except by coincidence) since the stdenv was based on the SDK because it's a lot of effort to get the source releases to build.
