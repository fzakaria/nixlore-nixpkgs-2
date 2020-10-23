From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput module failing to load, wanted `GLIBC_2.32` but have `glibc 2.31`
Date: Fri, 23 Oct 2020 15:31:23 +0000
Message-ID: <101457.c715414533@nixpkgs.nixlore.dev>
In-Reply-To: <101457@nixpkgs.nixlore.dev>
References: <101457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101457#issuecomment-715414533
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar (regarding https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-715392121) yeah, this does indeed seem to be due to impurities that result in the executable loading an older glibc version than expected.

@06kellyjac is it possible that you use different revisions/channels for NixOS (root) and home-manager (your user I assume)?
(Or maybe something else listed in https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-673448547)
