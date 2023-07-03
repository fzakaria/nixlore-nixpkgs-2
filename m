From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: No module named 'gi'
Date: Mon, 03 Jul 2023 12:04:07 +0000
Message-ID: <235345.c1618105271@nixpkgs.nixlore.dev>
In-Reply-To: <235345@nixpkgs.nixlore.dev>
References: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345#issuecomment-1618105271
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @eyJhb, I see you are listed as the Dropbox nix package maintainer.

Can confirm that dropbox is broken on latest stable and unstable NixOS.

Would you be willing to take a look? I'm using home-manager which doesn't say anything, but a manual `dropbox start -i` results in `No module named 'gi'`, which blocks Dropbox from running and syncing.
