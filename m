From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 28 Jul 2022 16:02:29 +0000
Message-ID: <126213.c1198346350@nixpkgs.nixlore.dev>
In-Reply-To: <126213@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#issuecomment-1198346350
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased (simple) and looked at the diff. Great to remove this duplication between docs and sources, as it looks like they indeed diverged ;).

Main things I noticed:
* backticks instead of ```
* no "Located at...."
* no link anchor
