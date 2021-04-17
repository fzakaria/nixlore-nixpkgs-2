From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Sat, 17 Apr 2021 12:15:34 +0000
Message-ID: <97972.c821813713@nixpkgs.nixlore.dev>
In-Reply-To: <97972@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#issuecomment-821813713
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/nixos/modules/services/hardware/power-profiles-daemon.nix#L37

I feel this is problematic, because regardless whether user enabled `power-profiles-daemon` or not, if they use `tlp`, the assertion fails
