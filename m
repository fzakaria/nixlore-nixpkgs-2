From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion (name' == name) failed at ... luksroot.nix:143:186
Date: Tue, 16 Feb 2021 21:51:57 +0000
Message-ID: <113337.c780140687@nixpkgs.nixlore.dev>
In-Reply-To: <113337@nixpkgs.nixlore.dev>
References: <113337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113337#issuecomment-780140687
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if you try changing `name = "root";` to `name = "luksroot";`, or `devices.luksroot` to `devices.root`?
