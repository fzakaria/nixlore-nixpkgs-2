From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 25 Sep 2020 04:34:18 +0000
Message-ID: <95369.c698714553@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-698714553
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ingenieroariel @maralorn Something happened to the closure size of hasura-graphql-engine in this merge. A xz packaged closure at piens/nixpkgs:2b0b078a64162ab193f2aeb1c88bd2e92f42e90c was about 20MB. Now, at nixos/nixpkgs-channels:nixos-20.09 (d447429cc2407f7e76b09299439991d777914f4e) it is above 400MB.
