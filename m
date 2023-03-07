From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: 0.1.0 -> 0.1.1
Date: Tue, 07 Mar 2023 21:47:44 +0000
Message-ID: <220046.r1329588322@nixpkgs.nixlore.dev>
In-Reply-To: <220046@nixpkgs.nixlore.dev>
References: <220046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220046#pullrequestreview-1329588322
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested building it and I noticed that it created `result/lib/pkgconfig/libdisplay-info.pc` instead of `result/lib/pkgconfig/display-info.pc` which matches the changelog.

**UPDATE** Tested this commit within this PR: https://github.com/NixOS/nixpkgs/pull/215343

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
