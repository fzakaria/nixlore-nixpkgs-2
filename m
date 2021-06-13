From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sun, 13 Jun 2021 08:04:15 +0000
Message-ID: <113940.c860171084@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#issuecomment-860171084
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some background info:

Swarm is going to go live on june 21st (i.e. it will switch to the Ethereum mainnet for incentives). v1.0.0 will be released on that day, and v1.0.0-rc2 is already tagged in the bee repo.

re other distros:

the main complexity comes from supporting multiple instances, but that's also the main benefit of the nix package. none of the other distros support running multiple instances. users are on their own if they want to run multiple bee nodes on one machine, which is the recommended way to increase the storage provided for the Swarm. they usually solve this by using Docker and virtualization.

let me know if i can clarify or simplify anything!
