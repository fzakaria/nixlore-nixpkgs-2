From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Tue, 30 Nov 2021 18:19:09 +0000
Message-ID: <131356.c982897378@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-982897378
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hardlink won't work for me, because my backup directory is on a different filesystem.

I can give the symlink another try to double-check I didn't mess anything up, and otherwise I'll live with the config not being backed up. Don't know if I want to bother upstream with this, from their point of view offering the parameter for configuration might be enough.
