From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Sun, 28 Nov 2021 13:31:30 +0000
Message-ID: <101964.c981086159@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-981086159
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some updates:
- `tsung` was updated to Python 3: https://github.com/NixOS/nixpkgs/pull/147536
- `graalvm`/`jvmci`/`mx` were removed quite some time ago: https://github.com/NixOS/nixpkgs/pull/141812. Both `babashka` and `clojure-lsp` uses `graalvm-ce` now, that doesn't depend on Python to build
- `pulseaudi-dlna` should be fixed on this PR: https://github.com/NixOS/nixpkgs/pull/146915
