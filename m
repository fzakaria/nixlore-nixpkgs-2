From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.4.10 -> 3.6.1
Date: Wed, 29 Dec 2021 16:25:28 +0000
Message-ID: <152520.c1002674605@nixpkgs.nixlore.dev>
In-Reply-To: <152520@nixpkgs.nixlore.dev>
References: <152520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152520#issuecomment-1002674605
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked and wmem was moved from epan/ to wsutil/ . Adjusting the path fixes the build but I wonder which thrid-parties depend on that. I've started a nixpkgs-review to see if it breaks anything. When I blame the line it says
`wireshark: include headers in wireshark.dev, to support building wireshark plugins` so it should be fine ?

NB: it passes nixpkgs-review \o/
