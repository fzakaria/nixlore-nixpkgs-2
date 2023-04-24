From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Mon, 24 Apr 2023 20:42:50 +0000
Message-ID: <200020.c1520799998@nixpkgs.nixlore.dev>
In-Reply-To: <200020@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#issuecomment-1520799998
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally took time to fix those conflict. Here are the test I did (and that I’ll likely do again on next update):

displaying portrait list of a monster
displaying the animated sprite of a monster (check wan and skytemple-rust)
test fetching extra sprite data from the server (the loup icon in sprite, test graphql and network)
displaying the graphical stat (test HTML rendering)
testing decoding and saving a script (test ExplorerScript)
testing starting the debugger (test py-desmume)
apply ASM patch (test armips)
