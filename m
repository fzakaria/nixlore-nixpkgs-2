From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma: leave `displayManager.setupCommands` alone
Date: Sun, 06 Nov 2022 22:46:44 +0000
Message-ID: <199881.r1169665561@nixpkgs.nixlore.dev>
In-Reply-To: <199881@nixpkgs.nixlore.dev>
References: <199881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199881#pullrequestreview-1169665561
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't apply your patch directly but setting `services.xserver.displayManager.setupCommands = lib.mkForce "";` does fix that issue. I've tested this both on my current Plasma setup and on a fresh one in a VM. It would be great if we could get this PR into 22.11.

Reviewed-by: azahi <azahi@users.noreply.github.com>
