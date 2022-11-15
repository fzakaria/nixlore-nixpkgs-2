From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 15 Nov 2022 12:20:06 +0000
Message-ID: <198130.c1315235017@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-1315235017
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably rather `services.nginx.virtualHosts.${cfg.localDomain}.extraConfig` since we don't want to change other hosts' configs.
