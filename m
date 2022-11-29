From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Tue, 29 Nov 2022 17:38:47 +0000
Message-ID: <197501.c1331031595@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1331031595
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fulfilled all pkg-config complaints of missing packages

These are just `Requires.private` dependencies. Since we are not doing static linking here, these can be safely ignored.

> The latest version always crashes for me after loading the gui.

I can't reproduce.
