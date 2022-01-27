From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm11-ce: 21.3.0 -> 22.0.0.2
Date: Thu, 27 Jan 2022 02:19:03 +0000
Message-ID: <156918.c1022782282@nixpkgs.nixlore.dev>
In-Reply-To: <156918@nixpkgs.nixlore.dev>
References: <156918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156918#issuecomment-1022782282
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `clojure-lsp` failure seems related to SVM. I think it is caused by Datalevin again? Since you're the maintainer @ericdallo, if you want to follow with this merge knowing this will break the `clojure-lsp` package (since I imagine you will need to fix this in `clojure-lsp`/`dataelvin` first), I can merge this.

`vscode-extensions.betterthantomorrow.calva` depends on `clojure-lsp` too, so once fixed it is fixed this also should be fixed.
