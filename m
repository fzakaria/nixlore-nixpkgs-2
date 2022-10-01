From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable `imap` extension by default
Date: Sat, 01 Oct 2022 15:26:16 +0000
Message-ID: <193925.c1264397990@nixpkgs.nixlore.dev>
In-Reply-To: <193925@nixpkgs.nixlore.dev>
References: <193925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193925#issuecomment-1264397990
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this breaks eval since the `imap` extension doesn't exist on darwin: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix#L347-L348
