From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos installer tests fail
Date: Wed, 26 Aug 2020 16:11:47 +0000
Message-ID: <96361.c680977471@nixpkgs.nixlore.dev>
In-Reply-To: <96361@nixpkgs.nixlore.dev>
References: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361#issuecomment-680977471
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By looking at the log, I expect we're missing `lvm2.override { udev = null; }`

Bingo, I'll create a PR.
