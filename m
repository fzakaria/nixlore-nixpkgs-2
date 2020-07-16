From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Thu, 16 Jul 2020 12:50:06 +0000
Message-ID: <92936.c659389410@nixpkgs.nixlore.dev>
In-Reply-To: <92936@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#issuecomment-659389410
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I've just pushed an update.  It turns out the magic word I needed was `mkMerge` https://nixos.org/nixos/manual/#sec-option-definitions-merging

I think this resolves all the issues we had.  PTAL :smile:
