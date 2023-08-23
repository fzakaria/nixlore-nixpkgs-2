From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 09:53:21 +0000
Message-ID: <250352.c1689653477@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#issuecomment-1689653477
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no nixpkgs contributor, but speaking from my years as Arch maintainer.

The tone is fine. Adding packages is "easy", it adds additional complexity for the distribution as a whole and removing them is "hard".

The bar to include something should always be there and people adding new packages *should* ask them self "is this only for me, or is this actually useful" before including new things.

If you add poorly maintained projects, someone down the line is going to be want to support newer compiler/dependency targets and be stuck on the poorly maintained project. This work requires effort that not everyone is capable of committing.

Having a repository of all software in the world, with a complete dependency chain is an impossible job to maintain with an ever increasing amount of complexity.
