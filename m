From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromiumBeta: Fix the build
Date: Tue, 25 Oct 2022 21:02:03 +0000
Message-ID: <197791.c1291138448@nixpkgs.nixlore.dev>
In-Reply-To: <197791@nixpkgs.nixlore.dev>
References: <197791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197791#issuecomment-1291138448
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`use_system_libwayland_server = true` should be enough to avoid the `libffi` dependency. I'll finalize the commit message if this works.

https://github.com/primeos/nixpkgs/commit/e87e5318ff34da16301def4a377ec0ff8ae5c138 should fix building with a `libffi` dependency but the current approach should be preferred for now.
