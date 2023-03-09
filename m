From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:02:56 +0000
Message-ID: <216246.c1462323137@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462323137
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed as well, sorry. Apparently, the new `node-packages.nix` is missing the `anser` package so I do need to do a full regeneration, which will take a few hours. I could bump `vscode-extensions.rust-lang.rust-analyzer` while I'm at it but it probably makes sense to open a new PR for that instead.

I agree ideally should be a discrete PR for node. When merged, rebase, and I can merge here, no problem.
