From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sun, 19 Dec 2021 17:35:00 +0000
Message-ID: <103997.c997430886@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-997430886
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other way round, if `updateWalker` is set then parsing `default.nix` works even without `default.upstream`. 

But yeah, I stopped actively monitoring for updates to packages that work well anyway, so whatever, you can drop the (pre-`updateScript`) updaters
