From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 03 Jun 2022 19:44:17 +0000
Message-ID: <175510.c1146303948@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1146303948
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wdym?

This is in reference to the second commit to this PR, which I would like to remove with a cleaner fix. Basically I just combine the `qtbase` `dev` and `out` attributes into a single derivation to please qmake (so that it could find the architecture specifications). 

I'd rather do this with a qt.conf. The docs for `QMAKESPEC` made it seem like I had to point it at a architecture specific configuration, meaning (I thought) I would have to create a mapper function to translate supported Nix arch triplets to their qmake equivalent names. Perhaps I just misundertstood this though, I'll try playing with it.
