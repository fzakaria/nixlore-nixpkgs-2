From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.259 -> 0.0.260
Date: Fri, 31 Mar 2023 00:38:19 +0000
Message-ID: <223802.c1491137233@nixpkgs.nixlore.dev>
In-Reply-To: <223802@nixpkgs.nixlore.dev>
References: <223802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223802#issuecomment-1491137233
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an issue for every rust package if it vendors jemalloc and it gets built via emulation.

I'll see if I can find any, if there are others I guess we'll want to put the fix in `buildRustPackage`.
