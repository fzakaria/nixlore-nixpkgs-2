From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failure to use the rusqlite rust crate - error: linking with `cc` failed: exit status: 1 (...) cannot find -lsqlite3: No such file or directory
Date: Thu, 11 Aug 2022 19:40:02 +0000
Message-ID: <185307.c1212412634@nixpkgs.nixlore.dev>
In-Reply-To: <185307@nixpkgs.nixlore.dev>
References: <185307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185307#issuecomment-1212412634
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a dependency on libsqlite, so you need the libsqlite package in your build environment.  You need to use nix-shell or similar for this, as libraries cannot be globally installed in NixOS configuration.
