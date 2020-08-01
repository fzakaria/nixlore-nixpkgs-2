From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Sat, 01 Aug 2020 07:09:09 +0000
Message-ID: <93700.c667485970@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-667485970
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `DynamicUser` changes the user ID then I don't recommend using it (for users already using bitcoind) because then `bitcoind` may not be able to access the files in it's data directory.
