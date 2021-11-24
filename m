From: "duzun" <duzun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Wed, 24 Nov 2021 17:22:14 +0000
Message-ID: <146384.c978079385@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-978079385
X-GitHub-Login: duzun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have lost a btrfs partition of 3.6TB due to this issue with bcache in writeback mode :(
Now I'm struggling to get back anything I can from the corrupt partition. It does not mount and the recovery command did not recover a lot of files.

I would never use bcache in writeback mode again ...
