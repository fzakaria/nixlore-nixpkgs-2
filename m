From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: fix permissions warning
Date: Mon, 10 Apr 2023 23:29:30 +0000
Message-ID: <221380.c1502466892@nixpkgs.nixlore.dev>
In-Reply-To: <221380@nixpkgs.nixlore.dev>
References: <221380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221380#issuecomment-1502466892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes it work again. Pls merge.

This is a warning which can be safely ignored because the file is already private in the systemd unit. ddclient just does not know that.
