From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/postfix: migrate test to use tlsTrustedAuthorities
Date: Sun, 25 Oct 2020 12:36:16 +0000
Message-ID: <94484.c716141219@nixpkgs.nixlore.dev>
In-Reply-To: <94484@nixpkgs.nixlore.dev>
References: <94484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94484#issuecomment-716141219
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: value is a function while a set was expected, at /home/hexa/git/nixos/master/nixos/tests/postfix.nix:14:19

I tried rebasing it, but now fails like so. Seems to have issues accesssing `certs.ca.cert`?
