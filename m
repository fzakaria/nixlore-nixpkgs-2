From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictsChromium: init at 115.0.5790.170
Date: Thu, 06 Jul 2023 10:23:10 +0000
Message-ID: <238805.c1623420293@nixpkgs.nixlore.dev>
In-Reply-To: <238805@nixpkgs.nixlore.dev>
References: <238805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238805#issuecomment-1623420293
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm perhaps these should be in a different attribute set?

some packages seem to just include all dictionaries in their build process

https://github.com/NixOS/nixpkgs/blob/639ad2f7510a154bc11184dc8b07b10e120c2240/pkgs/applications/editors/rstudio/default.nix#L153
