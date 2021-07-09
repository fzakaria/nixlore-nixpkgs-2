From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 09 Jul 2021 09:09:06 +0000
Message-ID: <129606.c877038344@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-877038344
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann: `rel8` is failing because the (only) version of opaleye we have is too new. Should we add an older opaleye to non-hackage-packages or look at patches for rel8? 

Also I didn't realise that the mark-broken script marked maintained packages broken, should this be something done manually instead?
