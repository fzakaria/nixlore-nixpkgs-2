From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Sat, 23 Oct 2021 12:14:37 +0000
Message-ID: <118655.c950143702@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-950143702
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be solved by setting `NIX_SSHOPTS` to `-t`

It just replies `Pseudo-terminal will not be allocated because stdin is not a terminal.`
Adding another `-t` just makes it do nothing

(Not using google-oslogin)
