From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Wed, 03 May 2023 12:04:04 +0000
Message-ID: <228965.c1532905767@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965#issuecomment-1532905767
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair point. The reason is, that utility-ht is in stackage-lts and comfort-glpk is not.
The tooling defaults to prefer the stackage version, if available.

If you want, we can exempt utility-ht from being hold back by stackage. That will only cause problems if any of the packages in stackage is incompatible with a newer utility-ht version.
