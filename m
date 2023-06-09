From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-filter: init at 1.4.6
Date: Fri, 09 Jun 2023 04:46:30 +0000
Message-ID: <236667.c1583969183@nixpkgs.nixlore.dev>
In-Reply-To: <236667@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667#issuecomment-1583969183
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please add it using `buildNpmPackage`?
We don't want to add new packages to `node-packages` as much as possible.

see, #229475
