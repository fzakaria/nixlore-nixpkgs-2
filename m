From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udisks2: don't enable by default
Date: Thu, 11 Aug 2022 08:46:33 +0000
Message-ID: <186028.r1069377418@nixpkgs.nixlore.dev>
In-Reply-To: <186028@nixpkgs.nixlore.dev>
References: <186028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186028#pullrequestreview-1069377418
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: since I have it disabled by default on my systems for years.

After looking through the desktop manager modules, I noticed that the ones that do not specify udisks2 and most likely are using it (MATE, lxqt) enable gvfs which at least can use udisks2. My suggestion would be to enable udisks2 in the `services.gvfs` module for minimal impact on existing desktop users.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
