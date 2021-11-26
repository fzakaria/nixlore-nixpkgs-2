From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd (pid 1) segfault on nixos-rebuild switch on nixos-unstable, perhaps unmountable mountpoint related?
Date: Fri, 26 Nov 2021 09:57:33 +0000
Message-ID: <147103.c979838633@nixpkgs.nixlore.dev>
In-Reply-To: <147103@nixpkgs.nixlore.dev>
References: <147103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147103#issuecomment-979838633
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd the fix has been merged into systemd-stable, and I asked in https://github.com/systemd/systemd/pull/21498#issuecomment-979837703 for a new tag.

How severe is this, as in how likely is it that others switching to 21.11 run into this?
