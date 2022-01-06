From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 14:05:38 +0000
Message-ID: <152055.c1006616968@nixpkgs.nixlore.dev>
In-Reply-To: <152055@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#issuecomment-1006616968
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried taking care of the first round of comments, let me know if anything. (I pushed force, so the changes might not be apparent.
- solana -> solana-cli (although the package name is solana-testnet-cli)
- added the missing buildInputs for linux.
- Curious to know if the checkPhase passes on linux.
