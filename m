From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Mon, 24 Aug 2020 09:21:04 +0000
Message-ID: <91213.c679013227@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-679013227
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this. Removing perl is pointless, since we still depend on perl in the base system. So we may as well make it available to users. `strace` is IMHO an indispensable debugging tool. I'd hate to log into a server to diagnose a problem and find that `strace` isn't available.
