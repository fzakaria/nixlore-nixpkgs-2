From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Tue, 03 May 2022 15:39:08 +0000
Message-ID: <169193.c1116244239@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1116244239
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj Responding to https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1115394008:

> and is also a problem on 21.11 so not a regression

It is also a regression on 21.11.  AFAICT nixos-rebuild used to work on 21.11, but got broken by #168418 (a backport!).
