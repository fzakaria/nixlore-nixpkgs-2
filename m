From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:40:55 +0000
Message-ID: <216246.c1462385796@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462385796
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Garmelon Coupling a global JS bump + package addition to a VSCode extension bump is not ideal. If you had already decoupled JS changes, the JS part would have been accepted/merged already. Seems to me there are less people willing to review VSCode extensions than JS bumps. Also the VSCode reviewer wouldn't have to review the JS bumps. Win-win.
