From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Fri, 30 Sep 2022 13:53:52 +0000
Message-ID: <192218.c1263606647@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1263606647
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `nix-shell -p julia_18` work for you? Since 4 days ago, we have a [new version packaged](https://github.com/NixOS/nixpkgs/pull/191926). I see that darwin is not officially supported, but you can try adding the darwin platform and build it. If it happens to work, let us know.
