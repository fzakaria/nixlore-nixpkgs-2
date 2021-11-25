From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd (pid 1) segfault on nixos-rebuild switch on nixos-unstable, perhaps unmountable mountpoint related?
Date: Thu, 25 Nov 2021 13:09:29 +0000
Message-ID: <147103.c979200838@nixpkgs.nixlore.dev>
In-Reply-To: <147103@nixpkgs.nixlore.dev>
References: <147103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147103#issuecomment-979200838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per the stable policy we can't touch systemd until after the release (or so). Lets pick this up after that is done...

This applies to major version bumps, but not minor bumps released in systemd-stable. Also see https://github.com/NixOS/nixpkgs/pull/147354#pullrequestreview-815968147.
