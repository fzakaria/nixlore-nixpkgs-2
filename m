From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: error out if $mountPoint has bad permissions
Date: Tue, 07 Jul 2020 22:52:00 +0000
Message-ID: <90431.c655177170@nixpkgs.nixlore.dev>
In-Reply-To: <90431@nixpkgs.nixlore.dev>
References: <90431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90431#issuecomment-655177170
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright - it looks like we need to add chmod 755 to https://github.com/NixOS/nixpkgs/blob/869dfc09c97cfcfbb0bce1890e10aeb17d033c39/nixos/lib/make-disk-image.nix#L185
