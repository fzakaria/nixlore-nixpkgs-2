From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] nixos/kresd: tell resolveconf to use local resolver
Date: Fri, 28 May 2021 06:25:55 +0000
Message-ID: <124509.c850174409@nixpkgs.nixlore.dev>
In-Reply-To: <124509@nixpkgs.nixlore.dev>
References: <124509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124509#issuecomment-850174409
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I [was](https://github.com/NixOS/nixpkgs/pull/124391#pullrequestreview-667950510) aware that it isn't 100%, but it's not just kresd and it's trivial to override.

In any case, I'm curious about possible motivation to run a resolver but _not_ use it for the local system.
