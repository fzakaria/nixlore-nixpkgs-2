From: "PowerCoder" <PowerCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] VLC add plugin support
Date: Tue, 17 Nov 2026 22:56:50 +0000
Message-ID: <150560.c6963429786@nixpkgs.nixlore.dev>
In-Reply-To: <150560@nixpkgs.nixlore.dev>
References: <150560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150560#issuecomment-6963429786
X-GitHub-Login: PowerCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are getting your wish in 26.11: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/vlc.nix

Even has the "plugins" option, but that may not work like you require from a brief look at it. Plugins require their own module in pkgs for one.

@kintrix007 tagging you in case you want to add something or update the issue.
