From: "maksar" <maksar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Thu, 10 Mar 2022 11:08:46 +0000
Message-ID: <163374.c1063937263@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1063937263
X-GitHub-Login: maksar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to this piece of code https://github.com/NixOS/nix/commit/e9c04c3351b4b3acae2d154b9aba808c3600054f

That is the only thing I found with "<REPEAT>" keywords in it.
