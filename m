From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Sat, 14 Aug 2021 14:24:20 +0000
Message-ID: <133785.c898900913@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898900913
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaeladler In this case it wouldn't be sufficient, because the rockspec in the git checkout built by nixpkgs is out of date relative to the rest of the checkout (hence the out-of-sync-ness)
