From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Sun, 30 Oct 2022 20:52:52 +0000
Message-ID: <195735.c1296348625@nixpkgs.nixlore.dev>
In-Reply-To: <195735@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#issuecomment-1296348625
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I use the generic implementation. To get the most of the sandboxing, there is a check if systemd-networkd is used, because `virtualOwner` cannot be empty in the nixos-scripts and then uses `root` by defaut.
