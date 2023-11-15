From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Wed, 15 Nov 2023 20:25:51 +0000
Message-ID: <195512.c1813210210@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1813210210
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I have a script that _doesn't_ produce those warnings: https://github.com/sersorrel/sys/blob/f7ff2fa325f786123a9b9e9a61b07be409dfb0b1/hm/discord/krisp-patcher.py (see the adjacent `default.nix` for a derivation)

use like so: `krisp-patcher ~/.config/discord/*/modules/discord_krisp/discord_krisp.node`
