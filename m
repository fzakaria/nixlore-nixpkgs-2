From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Fri, 05 Feb 2021 14:16:45 +0000
Message-ID: <111864.c774058847@nixpkgs.nixlore.dev>
In-Reply-To: <111864@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#issuecomment-774058847
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit f6490f2 is building clojure-lsp completely from source. It will not work since `clojure-lsp` needs GraalVM 21.0.0 to compile, but since it is not working right now I decided to push this refactoring.
