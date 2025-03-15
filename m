From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve logging when running fetchUrl
Date: Sat, 15 Mar 2025 09:42:04 +0000
Message-ID: <156930.c2726395692@nixpkgs.nixlore.dev>
In-Reply-To: <156930@nixpkgs.nixlore.dev>
References: <156930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156930#issuecomment-2726395692
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would appreciate some pointers where such a change would have to be done. [I did find this, which looks like it might be the definition of fetchurl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix).

That would mean [that this `builder.sh` file would need changing to periodically print status updates during the download?](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh). I'd appreciate some guidance if this is the wrong place.
