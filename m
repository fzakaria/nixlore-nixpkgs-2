From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sun, 22 Nov 2020 02:39:47 +0000
Message-ID: <104425.c731676753@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731676753
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't package dwarfdump on darwin - I tried getting it to work but it seems nontrivial. I'll keep looking as I think that would ultimately be the best approach, but I wouldn't want that to hold up this update.
