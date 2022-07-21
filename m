From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: Limit threads
Date: Thu, 21 Jul 2022 05:50:23 +0000
Message-ID: <182181.c1191068150@nixpkgs.nixlore.dev>
In-Reply-To: <182181@nixpkgs.nixlore.dev>
References: <182181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182181#issuecomment-1191068150
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true. It should have been enough to set OMP_NUM_THREADS to NIX_BUILD_CORES
Thanks for merging and backporting!
