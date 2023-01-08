From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: don't fail installPhase on missing makefile
Date: Sun, 08 Jan 2023 18:46:05 +0000
Message-ID: <209255.c1374901173@nixpkgs.nixlore.dev>
In-Reply-To: <209255@nixpkgs.nixlore.dev>
References: <209255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209255#issuecomment-1374901173
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The revisions to the status messages seem like a good solution to the issue to me. Tested as described and it works. Don't forget to remove the test commit which mucks with `hello`.
