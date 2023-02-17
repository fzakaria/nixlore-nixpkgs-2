From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Fri, 17 Feb 2023 19:10:20 +0000
Message-ID: <215715.c1435116944@nixpkgs.nixlore.dev>
In-Reply-To: <215715@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#issuecomment-1435116944
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, we might want to add some tests to [`master`/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix?rgh-link-date=2023-02-17T19%3A03%3A41Z)

already did for gdk-pixbuf in https://github.com/NixOS/nixpkgs/pull/208537/files#diff-fa727d655e0d18c0ba8bb953613ed08fb7853f04b226341ee2fe6b17957cf523R74

for gobject-introspection there's already `typelib-x` tests written by you
