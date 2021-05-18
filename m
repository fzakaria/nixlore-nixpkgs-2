From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_15: run test suite and mark as broken
Date: Tue, 18 May 2021 07:09:02 +0000
Message-ID: <121114.c842913778@nixpkgs.nixlore.dev>
In-Reply-To: <121114@nixpkgs.nixlore.dev>
References: <121114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121114#issuecomment-842913778
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 16 May 2021, Samuel Ainsworth wrote:
> 
> @ninjin Yeah, I think that all makes sense. IMHO either we should remove julia_15 or mark it as broken.

Agreed. Could you add a comment above `broken = true;` stating that it fails to pass its test suite? I guess also throw in a rebase while you are at it.

Other than that this is good to merge in my book and should really be so before #121972 hits is three days.
