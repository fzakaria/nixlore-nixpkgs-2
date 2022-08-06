From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfshttpclient is broken on master
Date: Sat, 06 Aug 2022 09:39:26 +0000
Message-ID: <185294.c1207183714@nixpkgs.nixlore.dev>
In-Reply-To: <185294@nixpkgs.nixlore.dev>
References: <185294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185294#issuecomment-1207183714
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Searching the repo](https://github.com/ethereum/web3.py/search?q=ipfshttpclient) yields a couple actual uses of ipfshttpclient in the code itself, so it seems that they actually use it. You can try adding `doCheck = false;` to `pkgs/development/python-modules/ipfshttpclient/default.nix`. If you can make web3.py work fine with that workaround then I'll see if I can disable the failing ipfshttpclient tests so it builds again.
