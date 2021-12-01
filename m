From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: update user and group descriptions
Date: Wed, 01 Dec 2021 09:55:42 +0000
Message-ID: <148043.c983473388@nixpkgs.nixlore.dev>
In-Reply-To: <148043@nixpkgs.nixlore.dev>
References: <148043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148043#issuecomment-983473388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds like a good idea, but if this text shows up in many places we'd prefer it be encapsulated similar to `mkEnableOption`. text looks fine, having it as an explicit note that grabs attention when skimming the description seems appropriate too

Perhaps a link to the manual would also be beneficial, as a place to describe the convention, the implementation pattern and the usage pattern (when set). These are important to document, but too much info for copying into each option.

Many modules could benefit from this, so I think it needs a tracking issue.
