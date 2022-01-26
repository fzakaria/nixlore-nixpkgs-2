From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Wed, 26 Jan 2022 15:05:24 +0000
Message-ID: <155688.c1022285067@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1022285067
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why isn't it the default that such changes are also tested against all other relevant architectures before merging it into master? (darwin in this particular situation) I appreciate the quick fix, but since hydra's build is [currently stuck](https://status.nixos.org/) it will probably take some time till the fix is online and I'm thinking this could have been avoided in the first place.neutral_face

1. Not reasonable to expect contributors to have multiple variants of hardware.
2. Darwin is a signficantly smaller community within nixpkgs
  - The original PR was opened in Nov 2021, but I don't think any darwin feed back was given.
  - [This has been an issue for a while](https://github.com/NixOS/rfcs/pull/112#issuecomment-963343615)
3. Increasing darwin compute is much more expensive (legally)

The main thing is just darwin user participation.
