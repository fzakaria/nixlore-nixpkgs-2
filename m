From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: don't attempt the .so if static, as it would fail
Date: Mon, 18 Sep 2023 07:40:54 +0000
Message-ID: <255693.c1722895787@nixpkgs.nixlore.dev>
In-Reply-To: <255693@nixpkgs.nixlore.dev>
References: <255693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255693#issuecomment-1722895787
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tested this successfully on `aarch64-darwin` by doing `nix-build . -A pkgsStatic.lmdb` with the checked out branch.
Have not checked whether the dymanic build still works, but I don't see why it wouldn't.
