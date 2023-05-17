From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python39Packages.geoip2
Date: Wed, 17 May 2023 14:06:16 +0000
Message-ID: <232181.c1551463845@nixpkgs.nixlore.dev>
In-Reply-To: <232181@nixpkgs.nixlore.dev>
References: <232181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232181#issuecomment-1551463845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't call Python 3.9 EOL just yet, it's only halfway its lifetime: [endoflife.date/python](https://endoflife.date/python)

python39Packages is unsupported, we currently only support and test python310Packages and python311Packages. https://github.com/NixOS/nixpkgs/blob/58e8f23b0a66a613bdb4d4157de13c41175f10be/pkgs/top-level/all-packages.nix#L17118-L17130
