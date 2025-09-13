From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sat, 13 Sep 2025 19:07:40 +0000
Message-ID: <239198.c3288743662@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3288743662
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is in shape to be re-reviewed. The change is now really compact. Mentioning the Nextcloud maintainers to ask them for a review: @bachp @britter @dotlambda @Ma27 @provokateurin. Edit: also @SuperSandro2000 which previously reviewed this PR already.

I already pointed out potential remaining questions:
- Whether to enable this by default.
- Whether to add a release note.
- Whether and how to modify the parameters to compressDrvWeb to include/exclude filetypes, directories or compressors.
- Whether to offer more fine-grained options to only provide e.g. `gzip` compression.
- The exact variable and documentation wording.
