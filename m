From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi fails to start due to libEGL glibc version mismatch
Date: Wed, 14 Apr 2021 07:58:04 +0000
Message-ID: <119329.c819314766@nixpkgs.nixlore.dev>
In-Reply-To: <119329@nixpkgs.nixlore.dev>
References: <119329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119329#issuecomment-819314766
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually installing it from unstable it worked.
the one from the stable channel did not, though i did not upgrade all the other stable packages before on this 20.09 system, perhaps that's why?

> libgl is impure even on nixos so you probably shouldn't mix versions like that.

good to know!
