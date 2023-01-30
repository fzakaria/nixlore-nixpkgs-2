From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite: 2021.12 -> 2022.12.7 and add desktop item
Date: Mon, 30 Jan 2023 22:25:08 +0000
Message-ID: <213559.c1409450443@nixpkgs.nixlore.dev>
In-Reply-To: <213559@nixpkgs.nixlore.dev>
References: <213559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213559#issuecomment-1409450443
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason my version omitted `${version}` in the derivation name, is that now the command to run burpsuite is `burpsuite-2022.12.7` :\

Oh, thanks for noticing. Fixed in #213661. Id like to keep the version in the package name if possible, so tools like https://gitlab.com/khumba/nvd work properly.
