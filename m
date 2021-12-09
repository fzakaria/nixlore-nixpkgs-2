From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dpdk: 21.04 -> 21.11 + various small updates
Date: Thu, 09 Dec 2021 08:38:52 +0000
Message-ID: <149759.c989629880@nixpkgs.nixlore.dev>
In-Reply-To: <149759@nixpkgs.nixlore.dev>
References: <149759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149759#issuecomment-989629880
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is now green. I'm not a huge fan of 7e472d6 but I have very little love for odp-dpdk's weird build system tricks to link against DPDK. I tried to use the appropriate configure flag to make it link dynamically, and it ended up generating a broken Makefile...

Now ready for review.
