From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: default createLocally to false
Date: Thu, 18 May 2023 17:40:03 +0000
Message-ID: <230888.c1553398462@nixpkgs.nixlore.dev>
In-Reply-To: <230888@nixpkgs.nixlore.dev>
References: <230888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230888#issuecomment-1553398462
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke my deployment: The systemd unit fails to start, because it misses the database configuration.

Is this expected? Some time ago, I got the message, that I need to remove
`dbhost` and `dbpassFile`. It would have been great if there were a similar message in this case, because it wasn't very intuitive to figure it out.

What is the expected way of getting to know what to do in this case? I figured it out by checking the git history of [nixos/modules/services/web-apps/nextcloud.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix)

Sorry for asking here, but I'm very new to Nix and try to find my way into it :)
