From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wordcloud: 1.6.0 -> 1.8.1
Date: Wed, 30 Dec 2020 06:20:15 +0000
Message-ID: <107906.c752342788@nixpkgs.nixlore.dev>
In-Reply-To: <107906@nixpkgs.nixlore.dev>
References: <107906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107906#issuecomment-752342788
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytestCheckHook somehow does not pick up the cython module. a manual check phase works however. I also added $out/bin to PATH to fix the other cli check.
