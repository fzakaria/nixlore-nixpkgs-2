From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: 2.1.0 -> 2.1.5
Date: Tue, 19 Jan 2021 15:19:22 +0000
Message-ID: <109929.c762910528@nixpkgs.nixlore.dev>
In-Reply-To: <109929@nixpkgs.nixlore.dev>
References: <109929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109929#issuecomment-762910528
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


You need to update the sha256 as well.

You can do this by changing the hash by 1 character and then running:

    nix-build . -A notcurses

Looks like it's:

    02x9a0z7mbgry2wsfai1l3jwb2zpcg4gq6a2w5d920ap2fixzy8b
