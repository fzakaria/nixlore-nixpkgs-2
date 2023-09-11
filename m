From: "daniel-sampliner" <daniel-sampliner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage causing overeager layer invalidation due to mtime
Date: Mon, 11 Sep 2023 02:33:51 +0000
Message-ID: <254421.c1713069145@nixpkgs.nixlore.dev>
In-Reply-To: <254421@nixpkgs.nixlore.dev>
References: <254421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254421#issuecomment-1713069145
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that sounds great!

I do have one "intrusive thought" nagging me: is that much flexibility needed? Instead should it be similar to the nix store which always has all files' mtime fixed at 1970-01-01?

Granted, hardcoding `mtime` and only allowing `created` to be configurable would not be a backwards-compatible change; I may just be a couple years too late to the party to be asking about this :laughing:.

In any case, I have no qualms with what you've suggested, since it would definitely solve my problem.
