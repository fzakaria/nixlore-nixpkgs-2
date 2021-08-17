From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Tue, 17 Aug 2021 07:26:55 +0000
Message-ID: <134404.c900061514@nixpkgs.nixlore.dev>
In-Reply-To: <134404@nixpkgs.nixlore.dev>
References: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404#issuecomment-900061514
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at this, and my guess is they are now using custom versions of ekg which will need to specially packaged as well (similarly to what is currently being done for `resource-pool`):

https://github.com/hasura/graphql-engine/blob/046da3caca6e62f4c24e8437c797d8e00e62d7ce/cabal.project#L70-L78
