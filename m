From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:24:30 +0000
Message-ID: <122428.c836522390@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#issuecomment-836522390
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `haskell.lib.enableCabalFlag` and `haskell.lib.disableCabalFlag`

Yes but that doesn't fix the dependencies. I'd want to set this flag when `callCabal2Nix` is called, not afterwards.
