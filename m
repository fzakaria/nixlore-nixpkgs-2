From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Tue, 10 Jan 2023 14:11:46 +0000
Message-ID: <203011.c1377342749@nixpkgs.nixlore.dev>
In-Reply-To: <203011@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#issuecomment-1377342749
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And the ability to add files to be included in the main nftables configuration, instead of lines -> [gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L189-L198](https://gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L189-L198) and [gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L116](https://gist.github.com/eyJhb/df58ee022def792c9609235631ede060#file-firewal-nftables-nix-L116)
> 
> I will suggest to use include statements in the `ruleset`. Or we can make `rulesetFile` to not conflicts with `ruleset` by using a include statement.

rulesetFile is no longer conflicting with ruleset, it just adds include statements now.
