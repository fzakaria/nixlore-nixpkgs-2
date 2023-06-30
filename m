From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnupg: fix gpg-agent when pinentryFlavor is null
Date: Fri, 30 Jun 2023 12:36:36 +0000
Message-ID: <240708.c1614591679@nixpkgs.nixlore.dev>
In-Reply-To: <240708@nixpkgs.nixlore.dev>
References: <240708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240708#issuecomment-1614591679
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hence I don't want /etc/gnupg/gnupg.conf to set it to anything, though I still want to use the systemd services NixOS provides.

But it shouldn't be a problem: your local gnupg.conf will override the global configuration.
