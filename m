From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: fix misspellings, capitalization, and improve some wording
Date: Thu, 12 May 2022 10:40:34 +0000
Message-ID: <172663.r970634957@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663#pullrequestreview-970634957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change is basically not reviewable. Since every commit only targets a different kind of mistake, every single commit requires to review the entire tree again.

What's more, this change is so big that it freezes the GitHub UI which is not great.

After having my browser freeze up like 5 times, I have at least been able to determine that you have changed some generated files, like `hackage-packages.nix` which would be rolled back anyways since the data is populated from upstream.

Please structure your changes so that they touch reasonable subtrees of nixpkgs, can be reviewed and merged *individually* and don't touch generated files.
