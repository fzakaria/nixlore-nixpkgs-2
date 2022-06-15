From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: remove dependence on git
Date: Wed, 15 Jun 2022 01:52:14 +0000
Message-ID: <174070.c1155886947@nixpkgs.nixlore.dev>
In-Reply-To: <174070@nixpkgs.nixlore.dev>
References: <174070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174070#issuecomment-1155886947
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe its because of the change of `zlib` in nixpkgs or the `git` version in `dugite`...

And maybe we can try to set the `env` to make `dugite` use the `git` in `nixpkgs`

I don't know if this will cause more problems. Let's have a try!
