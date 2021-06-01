From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Tue, 01 Jun 2021 11:46:27 +0000
Message-ID: <120260.c852059158@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#issuecomment-852059158
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 how did you inspect the test machine and find the contents of the files?

I evaluated the test from master and with this PR applied. Then I used `nix-store -qR | grep homeserver.yaml` to get the config file derivations and then realized those drvs.
