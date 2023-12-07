From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 07 Dec 2023 20:49:02 +0000
Message-ID: <243169.c1846091673@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1846091673
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I didn't know that. If other related security programs are reusing this format as well, maybe it actually would make sense to put it into `pkgs-lib`?

I don't think so other than these, security.ipa just uses it because it also writes /etc/krb5.conf.
