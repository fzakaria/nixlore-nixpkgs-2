From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Tue, 06 Sep 2022 15:23:30 +0000
Message-ID: <189331.c1238303142@nixpkgs.nixlore.dev>
In-Reply-To: <189331@nixpkgs.nixlore.dev>
References: <189331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189331#issuecomment-1238303142
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Second PR -> #189992

Please, refrain from opening new PRs. It loses review history. And makes reviewer life hell.

Also, build package after every change. Again I found mistakes that if you were building the package yourself this would not be happening.

To build:
* `nix build .#vscode-extensions.2gua.rainbow-brackets` (flakes command)
