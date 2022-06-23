From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: 1.9.1 -> 1.9.2
Date: Thu, 23 Jun 2022 15:03:07 +0000
Message-ID: <178660.c1164523531@nixpkgs.nixlore.dev>
In-Reply-To: <178660@nixpkgs.nixlore.dev>
References: <178660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178660#issuecomment-1164523531
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisq 1.9.2 is a hotfix to update Tor to 0.4.7.7. It's an attempt to address the current DDoS attack on the Tor network. See https://github.com/bisq-network/bisq/releases/tag/v1.9.2

The bisq-desktop package does not use the bundled Tor binary. Instead if uses the Tor client provided by Nixpkgs, which is currently tor-0.4.7.8. Therefore, the 1.9.2 update does not provide us any benefit.

Assuming that `nixpkgs-update` can handle it, I propose to skip this update.
