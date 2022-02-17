From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: remove onlyLicenses check
Date: Thu, 17 Feb 2022 12:48:30 +0000
Message-ID: <160467.c1042915400@nixpkgs.nixlore.dev>
In-Reply-To: <160467@nixpkgs.nixlore.dev>
References: <160467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160467#issuecomment-1042915400
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual says this:

> The meta.license attribute should preferably contain a value from lib.licenses defined in [nixpkgs/lib/licenses.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix), or in-place license description of the same format if the license is unlikely to be useful in another expression.

In any case, this check isn't ensuring that `meta.license` is known, only that the block/allowlisted licenses are. The latter would maybe make sense if the former was done, but it's not.
