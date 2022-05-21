From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpointHook: Allow use of breakpointHook when cross-compiling
Date: Sat, 21 May 2022 13:22:08 +0000
Message-ID: <173604.c1133633613@nixpkgs.nixlore.dev>
In-Reply-To: <173604@nixpkgs.nixlore.dev>
References: <173604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173604#issuecomment-1133633613
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if you add breakpointHook to nativeBuildInputs and then try to build pkgsCross.mingwW64.(package). It doesn't even try to build
