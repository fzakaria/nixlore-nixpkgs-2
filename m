From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/stage-1-systemd: ZFS support
Date: Wed, 13 Apr 2022 20:28:39 +0000
Message-ID: <168269.r941514056@nixpkgs.nixlore.dev>
In-Reply-To: <168269@nixpkgs.nixlore.dev>
References: <168269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168269#pullrequestreview-941514056
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I left some questions on the code that got moved around. It's also a gnarly script, might be nice to move it to a separate file and so it's easier to shellcheck it. Or maybe use `writeShellApplication`.

Reviewed-by: lovesegfault <lovesegfault@users.noreply.github.com>
