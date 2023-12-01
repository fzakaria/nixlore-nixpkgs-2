From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add systemd-tmpfiles exclusion of temporary directories
Date: Fri, 01 Dec 2023 09:55:43 +0000
Message-ID: <257828.c1835798241@nixpkgs.nixlore.dev>
In-Reply-To: <257828@nixpkgs.nixlore.dev>
References: <257828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257828#issuecomment-1835798241
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does that even happen? I've never seen this before.

I know this is long ago, but I've experienced this multiple times on my 3d printer setup w/ Klipper.
So Klipper is managing my 3d printer, w/ a webinterface for uploading 3d prints, which I may not use in 2-3 weeks, and then suddenly when I needed it, I just got weird error messages. But never made this connection (to systemd-tmpfiles).

Thanks for this PR, I really appreciate not having to restart my RPi each time I want to print (every other week or so) :)
