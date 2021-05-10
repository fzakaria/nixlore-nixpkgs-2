From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-instrument: fix build
Date: Mon, 10 May 2021 08:14:13 +0000
Message-ID: <122329.c836345264@nixpkgs.nixlore.dev>
In-Reply-To: <122329@nixpkgs.nixlore.dev>
References: <122329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122329#issuecomment-836345264
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [pr](https://github.com/zwilias/elm-instrument/pull/5) upstream does not build at the moment since optparse-applicative 0.16 is not available yet on stackage (If I understand correctly, I'm not familiar with haskell package managers). So I've converted the fix to a patch instead for now.
