From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: warn if buildFlags is used
Date: Sun, 22 Aug 2021 08:47:57 +0000
Message-ID: <132845.c903235237@nixpkgs.nixlore.dev>
In-Reply-To: <132845@nixpkgs.nixlore.dev>
References: <132845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132845#issuecomment-903235237
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed `buildFlags` on master so I've updated this to only warn about that for now, I'll continue removing `buildFlagsArray` (~200 left) and add a warning for it in a follow up.
