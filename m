From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] libde265: 1.0.10 -> 1.0.11
Date: Wed, 15 Feb 2023 08:36:10 +0000
Message-ID: <214074.c1430941927@nixpkgs.nixlore.dev>
In-Reply-To: <214074@nixpkgs.nixlore.dev>
References: <214074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214074#issuecomment-1430941927
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep sure:
* it contains the proper upstream fix for the pkgconfig file that was broken by the 1.0.9 -> 1.0.10 upgrade
* AFAIK no CVE ID have been assigned but it contains security related fixes which at least could provoke a DoS (https://github.com/strukturag/libde265/issues/377 https://github.com/strukturag/libde265/issues/378 https://github.com/strukturag/libde265/issues/379 https://github.com/strukturag/libde265/issues/380 https://github.com/strukturag/libde265/issues/381)
