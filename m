From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Many improvements to haskell.packages.ghcHEAD
Date: Wed, 17 Nov 2021 13:24:28 +0000
Message-ID: <146381.c971580113@nixpkgs.nixlore.dev>
In-Reply-To: <146381@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381#issuecomment-971580113
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me be the advocate of the devil for a second.

The obvious alternative would be to not care about ghcHEAD in this way.

I am not against people tinkering with ghcHEAD in nixpkgs. But if we dedicate our update script and more hydra time to this, this will cost us energy. Especially once this appears in our build report and might delay a merge.
