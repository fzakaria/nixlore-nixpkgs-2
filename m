From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Sun, 25 Oct 2020 23:15:39 +0000
Message-ID: <101207.c716229007@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716229007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how exactly to do that approach.  Merging from master breaks things here, as the revert done on master didn't undo the effect on subsequent merge-bases.  Practically speaking, _part_ of changes "in this PR" (against master) were merged into master and then reverted,
