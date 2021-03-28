From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 19:48:19 +0000
Message-ID: <117890.c808949453@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#issuecomment-808949453
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs.findutils` ignores `/etc/updatedb.conf`

How is this related?

> but we could do

What's wrong with the current idea where we rely on `updatedb` to read `/etc/updatedb.conf` by it's own?
