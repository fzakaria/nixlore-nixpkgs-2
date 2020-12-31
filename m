From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Thu, 31 Dec 2020 08:53:35 +0000
Message-ID: <107688.c752893945@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-752893945
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens on a regular ext4 too: you jut have to have little or no reserved space.
IIRC the error is related to writing the Nix database: /nix/var/nix/db/db.sqlite.
