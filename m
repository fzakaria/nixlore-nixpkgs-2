From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Sat, 06 Aug 2022 10:52:05 +0000
Message-ID: <161570.c1207193553@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1207193553
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation change in https://github.com/NixOS/nixpkgs/pull/185406. Now what I need is a script for fixing all Python expressions. Should have fixed this right away since there are over 2000 Python expressions using `checkInputs` now.
