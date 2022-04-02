From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 20:21:56 +0000
Message-ID: <166879.c1086716219@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086716219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~(I'm currently tweaking this to reduce the amount of rebuilds it causes; mainly limiting `fixPathToUsrBinFileInConfigureScript` on `hostPlatform.isx86_64` to cross-compiles-only)~~

[done](https://github.com/NixOS/nixpkgs/pull/166879/commits/a0315d64985efeb061ef1ad39efb134618d5a603)
