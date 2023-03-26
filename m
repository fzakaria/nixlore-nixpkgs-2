From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: 1.2.9 -> 1.3.1
Date: Sun, 26 Mar 2023 16:29:12 +0000
Message-ID: <222033.c1484150504@nixpkgs.nixlore.dev>
In-Reply-To: <222033@nixpkgs.nixlore.dev>
References: <222033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222033#issuecomment-1484150504
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @vcunat, thanks for merging!

Looking at the merge commit build on ofborg, it seems that the fetchpatch call has a hash mismatch though.
It doesn't fail locally, the hash is correct, but why does it fail in CI?
