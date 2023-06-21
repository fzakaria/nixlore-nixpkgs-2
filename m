From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: allow attrs for overrideAttrs
Date: Wed, 21 Jun 2023 06:43:13 +0000
Message-ID: <208276.c1600270997@nixpkgs.nixlore.dev>
In-Reply-To: <208276@nixpkgs.nixlore.dev>
References: <208276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208276#issuecomment-1600270997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be implemented in `mkDerivation` itself, so that a bare `mkDerivation` without `callPackage` also supports this, so that all `.overrideAttrs` behave the same.
This has been attempted before, but it appears to have stalled and been closed without giving a reason. I'll ask.
 - https://github.com/NixOS/nixpkgs/pull/146347
