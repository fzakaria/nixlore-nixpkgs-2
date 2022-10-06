From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Thu, 06 Oct 2022 11:07:54 +0000
Message-ID: <194238.c1269825318@nixpkgs.nixlore.dev>
In-Reply-To: <194238@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#issuecomment-1269825318
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added an extra `sed` to correctly set the version number in the resulting binary. Because upstream uses `goreleaser`, which can only use the latest git tag from the build directlry, this is necessary to get the version number in `--help`.
