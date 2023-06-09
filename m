From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: init at 21.0.5
Date: Fri, 09 Jun 2023 04:39:51 +0000
Message-ID: <236683.c1583965396@nixpkgs.nixlore.dev>
In-Reply-To: <236683@nixpkgs.nixlore.dev>
References: <236683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236683#issuecomment-1583965396
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you please add it using `buildNpmPackage`?
We don't want to add new packages to `node-packages` as much as possible.

see, #229475
