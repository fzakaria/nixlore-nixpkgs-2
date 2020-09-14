From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 21:26:56 +0000
Message-ID: <97996.c692323652@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692323652
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it is deprecated it seems like it would make sense to keep the definition in the package that requires it, so it can be removed once it isn't needed any more, but this is used by at least 2 used packages, also the expression might deviate significantly from the new version, would that end up being too verbose keeping in a per-use override? Would it be better to add a separate pythonPackages.bcrypt_3_1, and use that in these packages?
