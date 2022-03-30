From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Wed, 30 Mar 2022 07:52:04 +0000
Message-ID: <163704.c1082746059@nixpkgs.nixlore.dev>
In-Reply-To: <163704@nixpkgs.nixlore.dev>
References: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1082746059
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to best migrate existing packages onto the new format? Perhaps we could have a cudatoolkit_11_6 package that just combines a bunch of small ones to emulate the old behavior?

We can try to generate a combined package but I think we can just keep the classic behemoth for the packages not yet migrated.

> How to package cuDNN? It doesn't seem to be included in /redist/ anywhere.

What is the issue with the current cudnn packages we fetch? Are those too big as well?
