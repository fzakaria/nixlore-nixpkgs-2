From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Sun, 11 Jul 2021 13:52:10 +0000
Message-ID: <129924.c877803731@nixpkgs.nixlore.dev>
In-Reply-To: <129924@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#issuecomment-877803731
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try `unsafeGetAttrPos` on `nixosSystem`'s `args.modules`?
