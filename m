From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: switched to Nix-provided protobuf.
Date: Wed, 15 Dec 2021 20:28:27 +0000
Message-ID: <150887.c995188949@nixpkgs.nixlore.dev>
In-Reply-To: <150887@nixpkgs.nixlore.dev>
References: <150887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150887#issuecomment-995188949
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl FYI, I don't have access to Darwin system and the hash should have changed => I had to put `fakeSha256` for now, will try to extract the right value from the ofborg's build logs for Darwin (but if you try building it on Darwin - please LMK what hash will you get).
