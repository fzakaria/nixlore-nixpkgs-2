From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmate-sh: init at 1.0.2
Date: Sat, 21 Jan 2023 08:16:12 +0000
Message-ID: <211819.r1264601475@nixpkgs.nixlore.dev>
In-Reply-To: <211819@nixpkgs.nixlore.dev>
References: <211819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211819#pullrequestreview-1264601475
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for these shell scripts, we tend to wrap it with what ever external programs it invokes, so that they works anywhere. We even have a tool to rewrite them with absolute path to external program: https://github.com/nix-community/patsh (It replaces resholve, in case you know about that one).
