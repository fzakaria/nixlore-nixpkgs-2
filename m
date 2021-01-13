From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: Add cargo hashes for Python 3.6/3.7/3.9 support
Date: Wed, 13 Jan 2021 00:10:50 +0000
Message-ID: <109039.c759116953@nixpkgs.nixlore.dev>
In-Reply-To: <109039@nixpkgs.nixlore.dev>
References: <109039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109039#issuecomment-759116953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why the hash changes at all. Is it selecting dependencies based on python version?

> are there any other examples in nixpkgs I may be able to look at for reference?

There are many update.sh files but I did not find any that generated a vendorSha directly. They generate it with vgo2nix or yaml2nix.

> It seems far easier to re-use nix's output than to independently figure out the cargo hash and paste it in.

Maybe we can try to build it in the update script and just put the hash in the file?
