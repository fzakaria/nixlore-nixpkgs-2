From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: allow specifying a protocol for a remote-builder when using `pkgs.nixUnstable`
Date: Mon, 26 Oct 2020 14:06:43 +0000
Message-ID: <100756.c716569102@nixpkgs.nixlore.dev>
In-Reply-To: <100756@nixpkgs.nixlore.dev>
References: <100756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100756#issuecomment-716569102
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that I wrongly assumed that specifying a protocol is only possible on `nixUnstable`. In fact it's sufficient to set `hostName` to e.g. `ssh-ng://hostname`, hence this change isn't needed. Sorry for that, will close it now.
