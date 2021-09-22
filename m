From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger Live Desktop does not work with Ledger HW devices due to use of fhsUserEnv
Date: Wed, 22 Sep 2021 16:45:17 +0000
Message-ID: <116361.c925101960@nixpkgs.nixlore.dev>
In-Reply-To: <116361@nixpkgs.nixlore.dev>
References: <116361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116361#issuecomment-925101960
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build ledger live from source and it didn't work because of the `yarn2nix` issue that @asymmetric mentioned. Patching libudev worked though.
