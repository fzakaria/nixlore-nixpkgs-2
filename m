From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: use ascii arrow
Date: Mon, 17 Jan 2022 17:59:44 +0000
Message-ID: <155309.c1014782264@nixpkgs.nixlore.dev>
In-Reply-To: <155309@nixpkgs.nixlore.dev>
References: <155309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155309#issuecomment-1014782264
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With compose key, it is as simple as pressing `Compose` followed by those two characters. But I would just suggest updating contributing to explicitly mention the Unicode alternative, rather than forbidding the ASCII variant.

One issue with switching `update.nix` to use ASCII is that `update.nix` is also used by repos which do not allow the ASCII variant, whereas Nixpkgs seems to have been tolerating the Unicode variant so far.
