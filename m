From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Tue, 18 Aug 2020 23:58:03 +0000
Message-ID: <95622.c675775809@nixpkgs.nixlore.dev>
In-Reply-To: <95622@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#issuecomment-675775809
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @bennofs 

I think we should merge as is. If there are some issues with reproducibility or correctness, then we can introduce the `enableParallelBuilding` switch.
