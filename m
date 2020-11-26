From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 11:11:05 +0000
Message-ID: <104908.c734236008@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734236008
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you will need to wrap the things manually. First, `dontWrapGApps = true;`

https://github.com/NixOS/nixpkgs/blob/ad8238c483133e617fe6dfc8855449c029a3775a/pkgs/applications/misc/genxword/default.nix#L39-L45
