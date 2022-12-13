From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bootstrapped-pip: do not assume pip has a postPatch field
Date: Tue, 13 Dec 2022 15:33:03 +0000
Message-ID: <205909.c1348816064@nixpkgs.nixlore.dev>
In-Reply-To: <205909@nixpkgs.nixlore.dev>
References: <205909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205909#issuecomment-1348816064
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pip` does not necessarily have a `postPatch` field.

I'm not sure what is that you're doing, but note that this was to make sure bootstrapped-pip stays in sync with pip. So, if you have replaced it with a different derivation you should also remove the `.exe`s that make pip unreproducible.
