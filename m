From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Wed, 08 Mar 2023 12:09:28 +0000
Message-ID: <205842.c1460061658@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1460061658
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [recently noticed](https://github.com/NixOS/nixpkgs/pull/219900) that using `postBuild` and `preBuild` (maybe others.. I didn't test) cause the vendor hash to change. Perhaps related?

Can you do a recursive diff of the two store entries? Maybe that will offer a clue?
