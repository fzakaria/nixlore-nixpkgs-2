From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Sat, 03 Dec 2022 00:26:52 +0000
Message-ID: <203938.c1335984438@nixpkgs.nixlore.dev>
In-Reply-To: <203938@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#issuecomment-1335984438
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

I was wondering if we should include all options like that. We're using freeform options following RFC42 but, [according to it](https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md#part-2-1), we should probably only explicitly include options that are either important, required for the program to run, or are secrets (so that the user can use a file instead).
