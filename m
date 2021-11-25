From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 25 Nov 2021 20:57:11 +0000
Message-ID: <147408.c979465688@nixpkgs.nixlore.dev>
In-Reply-To: <147408@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#issuecomment-979465688
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't matter here since the config file here is just a trivial set of key value pairs, of types int / bool / string. So either of toml or ini will work just fine. I just don't see why the ini format should fail.

The `ini` format requires a top level section.

I'll try to get back to this and review it tonight!
