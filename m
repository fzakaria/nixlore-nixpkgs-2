From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use the same clang/libclang as rustc
Date: Mon, 06 Feb 2023 04:28:32 +0000
Message-ID: <207352.c1418500022@nixpkgs.nixlore.dev>
In-Reply-To: <207352@nixpkgs.nixlore.dev>
References: <207352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207352#issuecomment-1418500022
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that reverting it is likely the best route for now, at least to avoid breakage until the next staging cycle.

cc @NixOS/rust
