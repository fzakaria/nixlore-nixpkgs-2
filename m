From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenUtau
Date: Sat, 19 Aug 2023 16:21:24 +0000
Message-ID: <236003.c1685038328@nixpkgs.nixlore.dev>
In-Reply-To: <236003@nixpkgs.nixlore.dev>
References: <236003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236003#issuecomment-1685038328
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it will not be cached by Hydra, no, since the resampler does not seem to have a license (or source code) and so is not necessarily legally distributable, as far as I could tell

If you can find evidence otherwise, though, I can update the license or I can get creative in allowing it to be cached without the resampler and then symlink it in a new derivation or something
