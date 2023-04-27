From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped: install gcc LTO plugin
Date: Thu, 27 Apr 2023 19:55:28 +0000
Message-ID: <188544.c1526308768@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544#issuecomment-1526308768
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I keep the tab open to get it working eventually.

Currently stdenv is in a bit of flux and will require more cleanups to fix things like `gccgo` (https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1524788078) and other one-off packages. When those settle down I'll try to plumb the plugin in a less hacky way.
