From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Fri, 07 Jan 2022 15:50:24 +0000
Message-ID: <152055.c1007515190@nixpkgs.nixlore.dev>
In-Reply-To: <152055@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#issuecomment-1007515190
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I've addressed all the concerns.

- I've renamed it to solana-testnet
- I've added the environment variables and dependencies you mentioned.
- I've checked again compilation.

I would like to merge testnet and then we can make a separate PR for mainnet. We might run into additional troubles (compilation or otherwise). Also it would be good to have it available earlier for other people to potentially test and give feedback.

Let me know if you have any other comment on testnet.
