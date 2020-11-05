From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 16:08:19 +0000
Message-ID: <102306.c722474282@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-722474282
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see that many redundant parts. Patching `darwin.apple_sdk.sdk.version` into `pyobjc_setup.py` could be moved into a setup hook. Maybe also the files should say that they are auto-generated so people are not starting to modify them directly.

Well, just look at the original https://github.com/NixOS/nixpkgs/pull/21829/commits/28e7f556ce22712197e8da38a21f3eee90d053fd
If I want modify that with something non-trivial, I don't need to work with esh templates because everything is expressed in Nix.
