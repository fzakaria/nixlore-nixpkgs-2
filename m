From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm11-ce: add support for aarch64-linux
Date: Mon, 18 Oct 2021 16:56:08 +0000
Message-ID: <141825.c945972558@nixpkgs.nixlore.dev>
In-Reply-To: <141825@nixpkgs.nixlore.dev>
References: <141825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141825#issuecomment-945972558
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relatively high number of rebuilds on Linux I think is caused by all the new packages being build to aarch64 (e.g.: `clojure-lsp`, `babashka`, etc.).
