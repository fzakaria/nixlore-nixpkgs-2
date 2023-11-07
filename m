From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subxt: init at 0.31.0
Date: Tue, 07 Nov 2023 20:13:49 +0000
Message-ID: <231226.c1799896655@nixpkgs.nixlore.dev>
In-Reply-To: <231226@nixpkgs.nixlore.dev>
References: <231226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231226#issuecomment-1799896655
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I remove subkey completly, as it was moved into the polkadot monorepo and the the Polkadot node already includes all the same functionalities under the `key` subcommand anyway. `subxt` was updated to the latest release.
