From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] python3Packages.protobuf: fix drv version
Date: Sat, 08 Oct 2022 18:38:12 +0000
Message-ID: <194111.c1272375770@nixpkgs.nixlore.dev>
In-Reply-To: <194111@nixpkgs.nixlore.dev>
References: <194111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194111#issuecomment-1272375770
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I give up pinning it back to 3.20. Now I did the reverse: just correct version to 4.21 and fix build failure of dependent packages by unrestrict the protobuf requirement. This should be fine according to https://github.com/NixOS/nixpkgs/pull/194112#issuecomment-1272271224
