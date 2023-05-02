From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-icon-theme: init at unstable-2021-07-21
Date: Tue, 02 May 2023 13:43:43 +0000
Message-ID: <229365.c1531504668@nixpkgs.nixlore.dev>
In-Reply-To: <229365@nixpkgs.nixlore.dev>
References: <229365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229365#issuecomment-1531504668
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks fine, but the darwin build has failed.
The icon itself is available for all platforms, but I think it is better to restrict it to "linux" like this.
https://github.com/NixOS/nixpkgs/blob/43297919d746de7b71fc83dba95272b2991ba20f/pkgs/data/icons/pop-icon-theme/default.nix#L39
