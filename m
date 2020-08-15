From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Sat, 15 Aug 2020 23:39:21 +0000
Message-ID: <93513.c674458133@nixpkgs.nixlore.dev>
In-Reply-To: <93513@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#issuecomment-674458133
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather we go back to the original which just outright removed `modSha256` without throws or warnings.

IMHO the error that `vendorSha256` is required is clear and it still allowed people to set `modSha256` if needed.
