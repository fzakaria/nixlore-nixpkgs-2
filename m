From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-local: apply patch to fix tests
Date: Sun, 04 Dec 2022 17:34:10 +0000
Message-ID: <204161.c1336474230@nixpkgs.nixlore.dev>
In-Reply-To: <204161@nixpkgs.nixlore.dev>
References: <204161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204161#issuecomment-1336474230
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > contents of the patch were the same though so the fetchpatch hash didn't update
> 
> https://github.com/mopidy/mopidy-local/commit/f2c198f8eb253f62100afc58f652e73a76d5a090.patch is not identical to https://github.com/mopidy/mopidy-local/commit/751b8a54ba978809cf2a8b51a0f29211b7095d0e.patch, the metadata before the diffstat differs. Does `fetchpatch` not take that into account?

Correct, `fetchpatch` normalizes patches and removes front matter and such

I did try to regenerate the hash just in case and it did come back the same
