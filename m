From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python38Packages # Python3x.pkgs vs Python3xFull.pkgs - e.g. pandas
Date: Tue, 29 Mar 2022 11:54:57 +0000
Message-ID: <108837.c1081777783@nixpkgs.nixlore.dev>
In-Reply-To: <108837@nixpkgs.nixlore.dev>
References: <108837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108837#issuecomment-1081777783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the packages using the full interpreter should also pass when the others pass. It's strange that sometimes it does not. However, Full is hardly used and we have no CI set up for it (nor the capacity for it).

I don't see anything we can do here really. Most packages will build just fine. When one doesn't, it's...strange, but then those could be investigated on a case-by-case base.
