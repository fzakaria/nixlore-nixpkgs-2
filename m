From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix non-meson cross builds
Date: Fri, 05 Aug 2022 00:59:57 +0000
Message-ID: <185097.c1205926346@nixpkgs.nixlore.dev>
In-Reply-To: <185097@nixpkgs.nixlore.dev>
References: <185097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185097#issuecomment-1205926346
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what did you build/try?

`pkgsCross.aarch64-multiplatform.libdbusmenu*` and `pkgsCross.aarch64-multiplatform.modemmanager`

this PR will also make the adding gobject-introspection to buildInputs PRs unneeded and the first commit will fix most todos in https://github.com/NixOS/nixpkgs/pull/184023
