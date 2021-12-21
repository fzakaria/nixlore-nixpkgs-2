From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sssctl` can't find the `memberof` module
Date: Tue, 21 Dec 2021 20:53:15 +0000
Message-ID: <151597.c999086899@nixpkgs.nixlore.dev>
In-Reply-To: <151597@nixpkgs.nixlore.dev>
References: <151597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151597#issuecomment-999086899
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have nixos 21.11 machines on Active Directory using sssd, and getent works as expected in my setup, although I do see the same issue with sssctl that you describe. I dont think the same issue applies to sssd that applies to sssctl, because the launch script for sssd sets the LDB_MODULES_PATH variable.
