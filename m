From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Mon, 13 Sep 2021 09:39:45 +0000
Message-ID: <128749.c918015851@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-918015851
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried giving the derivation a name to see if that would change anything (passing a `name` argument to fetchNodeModules`, the same thing happens, two paths are created, an invalid one and a valid one. The symlink is made on the invalid one).
This time the store path was properly gc'ed upon removing the result symlink.
