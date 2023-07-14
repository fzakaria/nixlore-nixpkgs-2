From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: add better support for meson cross compiling
Date: Fri, 14 Jul 2023 11:48:31 +0000
Message-ID: <243436.c1635748119@nixpkgs.nixlore.dev>
In-Reply-To: <243436@nixpkgs.nixlore.dev>
References: <243436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243436#issuecomment-1635748119
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least DPDK expects a custom property, when compiling for ARM64 (e.g. platform = 'bluefield').This may can be deduced from host or target system, but at least this property only has a meaning to DPDK.
