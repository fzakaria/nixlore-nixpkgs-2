From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Tue, 10 Dec 2024 13:06:57 +0000
Message-ID: <259092.c2531588141@nixpkgs.nixlore.dev>
In-Reply-To: <259092@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#issuecomment-2531588141
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe LoadCredential should be used for stateVersion < 25.05 to ensure that the secret is readable for existing setups?

Might be easier and faster to just change the default value of `networking.wireguard.useNetworkd` for `stateVersion < 25.05`
