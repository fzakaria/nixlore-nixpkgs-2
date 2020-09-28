From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: fix broken pffft reference
Date: Mon, 28 Sep 2020 01:33:36 +0000
Message-ID: <98237.c699723279@nixpkgs.nixlore.dev>
In-Reply-To: <98237@nixpkgs.nixlore.dev>
References: <98237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98237#issuecomment-699723279
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few things wrong with this:
1. it needs to go into release-20.09, not nixos-20.09
2. it includes the wrong commits, 2865a88/be92e21 is completely unrelated and 5096b51/f2a5a20 is the merge instead of the actual change.

See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes for more details on how to backport changes.
