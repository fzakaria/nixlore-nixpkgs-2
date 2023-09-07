From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Thu, 07 Sep 2023 05:15:10 +0000
Message-ID: <96199.c1709487673@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-1709487673
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, I'd conclude that since a certain Picard update, it no longer records the path to `fpcalc` from `$PATH` in `Picard.ini`, hence this is no longer an issue, at least if you remove the `~/.config/MusicBrainz` directory and launch Picard again.
