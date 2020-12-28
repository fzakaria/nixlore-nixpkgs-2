From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 16:12:51 +0000
Message-ID: <107768.c751768449@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751768449
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it seems that we can get around it by using fetchurl: https://github.com/NixOS/nixpkgs/pull/107813
I tried to see if there's a way to use "cleanSourceWith" (https://github.com/NixOS/nixpkgs/blob/master/lib/sources.nix#L49) but I'm still not 100% sure that would get around the sha256 issue with fetchGithub

Let me know what you think :)
