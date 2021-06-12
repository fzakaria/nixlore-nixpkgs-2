From: "frenck" <frenck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambee: init at 0.2.1
Date: Sat, 12 Jun 2021 11:57:38 +0000
Message-ID: <126326.c860043468@nixpkgs.nixlore.dev>
In-Reply-To: <126326@nixpkgs.nixlore.dev>
References: <126326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860043468
X-GitHub-Login: frenck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a Home Assistant dependency and as a dependency it has to be present otherwise users would not be able to use the ambee integration.

That is not true. It is a pure Python package, Home Assistant will just fetch it from PyPi using pip.

> @frenck, what's the reason you are against it?

If users experiencing issues with the ambee library in this package, they will knock on my door. And I'm not willing to support that or accept that burden. Especially as I don't see a good repacking reason in this case.
