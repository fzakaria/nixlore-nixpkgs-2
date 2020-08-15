From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: remove modSha256
Date: Sat, 15 Aug 2020 06:33:18 +0000
Message-ID: <93513.c674357488@nixpkgs.nixlore.dev>
In-Reply-To: <93513@nixpkgs.nixlore.dev>
References: <93513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93513#issuecomment-674357488
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was not present in 20.03. If users upgrade to 20.09 all their packages needs an update. If you have a infrastructure large enough, you may not upgrade all installations at once.

Yes, it is a breaking change that is documented.

People will need to set `vendorSha256 = null` anyway to use `modSha256` so I don't see why we need to keep it around for another release cycle.
