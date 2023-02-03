From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tpm2 driver init
Date: Fri, 03 Feb 2023 16:45:11 +0000
Message-ID: <210896.c1416126065@nixpkgs.nixlore.dev>
In-Reply-To: <210896@nixpkgs.nixlore.dev>
References: <210896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210896#issuecomment-1416126065
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out there needs to be some more fixes in that PR, as `systemd-251.11`'s `systemd-cryptsetup` seems to be tripping over an assertion. Let's continue the discussion in https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416118813.
