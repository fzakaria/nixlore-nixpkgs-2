From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Sun, 04 Dec 2022 13:57:20 +0000
Message-ID: <182250.c1336418382@nixpkgs.nixlore.dev>
In-Reply-To: <182250@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#issuecomment-1336418382
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps we should do the the downloading in a fod and then the patchutils stuff in a non fod to prevent hash incompabilities when we update patchutils
