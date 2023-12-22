From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Fri, 22 Dec 2023 09:34:08 +0000
Message-ID: <258058.c1867457077@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1867457077
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need these settings into [config file](https://github.com/NixOS/nixpkgs/blob/a31f1521f0b989e5f8eabaf4d237836d23a04706/nixos/modules/services/torrent/transmission.nix#L40).
`rename-partial-files = true;`
`lpd-enabled = false;`

LPD should be disabled by default as stated [here](https://trac.transmissionbt.com/ticket/3060#comment:39).
Strangely, partial files are not being renamed anymore with V4. Maybe this is related to https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1741416536?
