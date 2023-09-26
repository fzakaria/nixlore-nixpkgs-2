From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.21 -> 0.3.24
Date: Tue, 26 Sep 2023 02:03:01 +0000
Message-ID: <255443.c1734715939@nixpkgs.nixlore.dev>
In-Reply-To: <255443@nixpkgs.nixlore.dev>
References: <255443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255443#issuecomment-1734715939
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build was failing on aarch64-darwin due to broken curl, but this was fixed by https://github.com/NixOS/nixpkgs/pull/255630.

With this change on the latest ~~master~~ staging, openblas builds fine on x86_64-linux, aarch64-linux, and aarch64-darwin.

This just needs a rebase and it's good to go.
