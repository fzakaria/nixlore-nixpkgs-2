From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Sat, 01 Aug 2020 12:25:29 +0000
Message-ID: <93700.c667523982@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-667523982
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DynamicUser` keeps all data under `StateDirectory` owned by the user the service runs by, even when that user changes.
