From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 15 Nov 2022 10:43:38 +0000
Message-ID: <198130.c1315125849@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-1315125849
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a lot of custom config. It is bound to go out of sync with the upstream recommendations eventually. Can we maybe instead simply use the upstream source config file and include it instead of replicating it? https://github.com/mastodon/mastodon/pull/19438/files#diff-47fc0317b265a70f29e18f9c34069ba84a520061e96d0b2dd03c9ee16cfc6b3e
