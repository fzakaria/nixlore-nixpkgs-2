From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Mon, 20 Feb 2023 18:07:13 +0000
Message-ID: <216340.c1437389975@nixpkgs.nixlore.dev>
In-Reply-To: <216340@nixpkgs.nixlore.dev>
References: <216340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216340#issuecomment-1437389975
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin fails
> 
> ```
> Builder called die: Cannot wrap '/nix/store/9kfz63d34d9nwpmz8d2arjhjmwcjgr0w-uwufetch-2.1/bin/uwufetch' because it is not an executable file
> ```

Can you check if `uwufetch` might be in `$out/local/bin/uwufetch`? I'm suspecting the hand-made Makefile.
