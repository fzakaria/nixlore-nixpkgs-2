From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak text-builder-linear
Date: Tue, 29 Nov 2022 22:02:05 +0000
Message-ID: <203590.c1331377556@nixpkgs.nixlore.dev>
In-Reply-To: <203590@nixpkgs.nixlore.dev>
References: <203590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203590#issuecomment-1331377556
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this fix is sensible. Since most software somehow (transitively) depends on text, you will end up with dependency conflicts very easily here. I think the answer is to potentially downgrade text-builder-linear to a version that still works with < 2.0 for GHC < 9.4
