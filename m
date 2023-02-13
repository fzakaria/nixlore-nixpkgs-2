From: "tqwewe" <tqwewe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.grc error regarding cat
Date: Mon, 13 Feb 2023 02:50:04 +0000
Message-ID: <208597.c1427254405@nixpkgs.nixlore.dev>
In-Reply-To: <208597@nixpkgs.nixlore.dev>
References: <208597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208597#issuecomment-1427254405
X-GitHub-Login: tqwewe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any advice on how I could use this change as of now? I'm new to NixOS and am having the same issue currently. I'm wondering if I can use this patch before its released

Edit: This seemed to work
```bash
nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -iA fishPlugins.grc
```
