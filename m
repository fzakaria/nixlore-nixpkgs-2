From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Thu, 10 Aug 2023 13:58:45 +0000
Message-ID: <248318.c1673278563@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#issuecomment-1673278563
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, `nix build '.#nixosTests.fcitx5'` builds failed on my machine which is related to qt on the master. And you can add sayura into update.py to make the script work with it.

So I just have to change `update.py` to make the test pass... right? Sorry I'm not particularly familiar with this workflow and I might be mistaken lol
