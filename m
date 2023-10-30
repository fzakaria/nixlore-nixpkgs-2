From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Mon, 30 Oct 2023 10:02:31 +0000
Message-ID: <229265.c1784854490@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#issuecomment-1784854490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Wait. Are we cross-compiling to the same architecture if not invoked by `pkgsCross`?

Chromium has its own totally custom build system, and it's a gigantic pain in the ass.  That's why chromium (and *&(^*&% QT) were among the very last parts of nixpkgs to support cross-compiling.
