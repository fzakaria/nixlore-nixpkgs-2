From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-21.05-darwin upgrade python 3.9.4 -> 3.9.6
Date: Mon, 09 Aug 2021 11:17:01 +0000
Message-ID: <133199.c895141545@nixpkgs.nixlore.dev>
In-Reply-To: <133199@nixpkgs.nixlore.dev>
References: <133199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133199#issuecomment-895141545
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a nix expert, but it might be a problem with binary cache.
It seems to me that 3.9.4 just need to be rebuild for MacOS from scratch, but it is loaded from cache.
`nix-shell --check` is not working on MacOS so it is hard to prove my assumption.
