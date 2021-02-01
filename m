From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck-htmlreport doesn't work
Date: Mon, 01 Feb 2021 12:46:20 +0000
Message-ID: <111303.c770830923@nixpkgs.nixlore.dev>
In-Reply-To: <111303@nixpkgs.nixlore.dev>
References: <111303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111303#issuecomment-770830923
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, me too!  As best as I can tell, `mkDerivation` automatically runs [`patch-shebangs.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh) which is why the shebang in `cppcheck-htmlreport` gets re-written, but how python enters the derivation exactly is not clear.
