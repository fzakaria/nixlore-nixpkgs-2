From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Housekeeping: Improve blockchain stuff organization and consistency
Date: Sun, 06 Dec 2020 14:03:52 +0000
Message-ID: <103890.c739507175@nixpkgs.nixlore.dev>
In-Reply-To: <103890@nixpkgs.nixlore.dev>
References: <103890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103890#issuecomment-739507175
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp That's great! Let me know if you need any help or review - I've been working on putting together derivations for other ethereum based projects like BSC etc.

My current (rough) plan is to start by doing top level organization in the form of `blockchain/ethereum`, `blockchain/bitcoin` etc, followed by various nodes at a second level for each network (such as bitcoind and btcd).

Next would be to standardize the modules to follow the current bitcoin module form of named services, so that testnets and mainnets can run concurrently. 

Let me know if there is anything I can help with!
