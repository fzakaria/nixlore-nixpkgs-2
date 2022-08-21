From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Sun, 21 Aug 2022 18:47:09 +0000
Message-ID: <179155.c1221600489@nixpkgs.nixlore.dev>
In-Reply-To: <179155@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#issuecomment-1221600489
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this fixes #162924. 🎉

@m1cr0man Per your comments in that issue, do you think this is still a good solution? Specifically wrt your concerns about attacks from the ACME end of things.

To be clear @jian-lin, this implementation looks sane + is in line with all of the other modules, so we can probably still merge in this in the meantime to ensure consistency, though I do wonder if overhauling the entire permissions situation like Luca said is the best longterm solution?
