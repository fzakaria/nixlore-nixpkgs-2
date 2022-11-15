From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Tue, 15 Nov 2022 09:32:12 +0000
Message-ID: <201227.c1315036272@nixpkgs.nixlore.dev>
In-Reply-To: <201227@nixpkgs.nixlore.dev>
References: <201227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201227#issuecomment-1315036272
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you update `vendorSha256` locally so that it's perturbed from what it currently is? Since the vendor derivation used by `buildGoModule` internally is a fixed-output derivation, it won't run again unless that's changed.

Thanks for the input. No, I didn't. How can I update it again? I tried lib.fakeSha256 but that didn't make any difference for the output.
