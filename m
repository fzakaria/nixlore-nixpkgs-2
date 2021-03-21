From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash_5 fails on hydra but succeeds locally
Date: Sun, 21 Mar 2021 10:48:36 +0000
Message-ID: <115177.c803553079@nixpkgs.nixlore.dev>
In-Reply-To: <115177@nixpkgs.nixlore.dev>
References: <115177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115177#issuecomment-803553079
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the 5.1 patch applies with mismatched timestamps, so configure and configure.ac both get their timestamps set to the current time, in that order. It’s then up to rounding whether this rule in Makefile.in gets triggered

Ouch, great find!
