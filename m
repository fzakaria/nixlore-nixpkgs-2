From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roundcube: Passwordfile failing with non-local PostgreSQL
Date: Sun, 12 Feb 2023 15:13:46 +0000
Message-ID: <215986.c1427057551@nixpkgs.nixlore.dev>
In-Reply-To: <215986@nixpkgs.nixlore.dev>
References: <215986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215986#issuecomment-1427057551
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your solution sounds reasonable to me, if you replace `explode` with something that takes into account escaped `:`. Would you mind opening a PR? Tag me on it, I'll review it.

As you can see the remote db feature of the module has probably never been used except by you; if you want this use case to be better maintained consider contributing a nixos test exercising it.
