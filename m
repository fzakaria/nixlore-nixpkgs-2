From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 28 Dec 2022 04:52:52 +0000
Message-ID: <207058.c1366366802@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1366366802
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6. Restart, and see that you have no firewall.

You should reload `nftables.service` instead of restarting it.
