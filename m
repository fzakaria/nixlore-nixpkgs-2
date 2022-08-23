From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 23 Aug 2022 15:07:23 +0000
Message-ID: <182953.c1224208032@nixpkgs.nixlore.dev>
In-Reply-To: <182953@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#issuecomment-1224208032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be simpler to just move `pkgs/development/python-modules/ansible/core.nix` to `hash` instead.
