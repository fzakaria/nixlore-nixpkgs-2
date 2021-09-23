From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove superfluous sha256:, convert hash = "sha256:..." to sha256 = "sha256:..."
Date: Thu, 23 Sep 2021 16:27:19 +0000
Message-ID: <139171.c925969477@nixpkgs.nixlore.dev>
In-Reply-To: <139171@nixpkgs.nixlore.dev>
References: <139171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139171#issuecomment-925969477
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of removing these exactly? The reason why I've started putting some in my recent updates is because I've used `lib.fakeSha256` to get the correct sha to use. The output printed by Nix contains the `sha256:` prefix. So IMHO, you are bound to having some prefixes like that reappear. (In general, I'm not in favor of treewide PRs that implement a formatting change without a linter to ensure it stays like this.)
